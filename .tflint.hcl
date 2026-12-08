# Wspólna konfiguracja tflint dla wszystkich modułów AIRCLOUD-PL.
# Dociągana przez reusable workflow (terraform-module.yml, job "lint") przez
# drugi `actions/checkout` repo .github w module-repo — jedno źródło prawdy,
# bez kopiowania do każdego modułu.
#
# Zakres v1: tylko wbudowany ("bundled") ruleset `terraform` — żadnych
# pluginów providerowych (tflint-ruleset-azurerm/google/aws). Katalog
# obejmuje 3 clouds, więc provider-specific linting to świadomie odłożony
# kolejny krok, nie część tego zestawu.
#
# Dobór reguł sprawdzony lokalnie na całym katalogu (39 repo, wszystkie
# clouds) przed wdrożeniem — patrz commit message / raport wdrożenia.

config {
  # Przykłady (examples/*) wołają moduł lokalnie (source = "../..") —
  # chcemy je skanować tym samym przebiegiem (patrz --recursive w workflow),
  # nie tylko root modułu.
  call_module_type = "local"
}

# --- Reguły pewne, bez fałszywych alarmów na tym katalogu ---

rule "terraform_deprecated_interpolation" {
  enabled = true
}

rule "terraform_deprecated_index" {
  enabled = true
}

rule "terraform_unused_declarations" {
  # Największa liczba realnych trafień w teście lokalnym (martwe zmienne,
  # głównie w azure-infrastructure-examples i azure-rbac-management) —
  # to jest sygnał, nie szum.
  enabled = true
}

rule "terraform_comment_syntax" {
  enabled = true
}

rule "terraform_typed_variables" {
  enabled = true
}

rule "terraform_required_version" {
  enabled = true
}

rule "terraform_required_providers" {
  enabled = true
}

# --- Konwencja nazewnictwa: katalog w praktyce trzyma się snake_case ---
# (sprawdzone na ~1300 nazwach variable/output/resource we wszystkich
# modułach — jedyne odstępstwa to fragmenty nazw AWS managed policy,
# np. "cluster_AmazonEKSClusterPolicy" w aws-eks-module — zasadne, żeby to
# wypływało jako Notice).

rule "terraform_naming_convention" {
  enabled = true
  format  = "snake_case"
}

# --- Dokumentacja zmiennych/outputów ---
# Root modułów (main.tf/variables.tf/outputs.tf) ma to pokrycie w 100% we
# wszystkich sprawdzonych repo — włączamy jako utrzymanie istniejącego
# standardu. W testach lokalnych jedyne trafienia były w examples/*
# (demo-outputy bez description) — niska liczba, poziom Notice, nie zalewa
# sygnału.

rule "terraform_documented_variables" {
  enabled = true
}

rule "terraform_documented_outputs" {
  enabled = true
}

# --- Odłożone / wyłączone świadomie ---

rule "terraform_standard_module_structure" {
  # WYŁĄCZONE: przy skanowaniu rekurencyjnym (--recursive, potrzebnym żeby
  # objąć examples/*) reguła trafia w examples/*/main.tf za brak
  # osobnego outputs.tf — a to jest idiomatyczny, zamierzony styl przykładów
  # w tym katalogu (output inline w jednym main.tf dla czytelności demo).
  # Root modułów i tak jest spójny (main/variables/outputs/versions) z
  # code review, więc reguła nie dodaje tu sygnału — tylko szum na co drugim
  # repo. Można wrócić do tego, uruchamiając ją tylko na katalogu głównym
  # (bez --recursive), jako odrębny, przyszły krok.
  enabled = false
}

rule "terraform_module_pinned_source" {
  # Włączone jako sieć bezpieczeństwa na przyszłość — dziś katalog nie ma
  # żadnych modułów wołających inne moduły przez zdalny, niepinowany source
  # (tylko lokalne "../.." w examples, co reguła ignoruje), więc 0 trafień
  # w teście lokalnym. Zostaje włączone, bo nic nie kosztuje i chroni przed
  # regresją, gdy ktoś kiedyś doda zależność z registry/git.
  enabled = true
}

rule "terraform_workspace_remote" {
  # Wyłączone: katalog nie używa terraform.workspace (0 wystąpień), a reguła
  # jest opiniotwórcza względem workflow, które i tak tu nie występuje.
  enabled = false
}
