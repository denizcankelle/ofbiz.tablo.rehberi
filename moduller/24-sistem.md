# Sistem, Kullanıcı ve Yetki Modülü

[← Ana sayfa](../README.md) · 57 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`USER_LOGIN`](#user_login) | Kullanıcı hesapları | 13 |
| [`USER_LOGIN_HISTORY`](#user_login_history) | Oturum açma geçmişi | 6 |
| [`USER_LOGIN_PASSWORD_HISTORY`](#user_login_password_history) | Parola değişikliği geçmişi | 4 |
| [`USER_LOGIN_SESSION`](#user_login_session) | Kullanıcının oturum verileri | 3 |
| [`USER_LOGIN_AUTH_FACTOR`](#user_login_auth_factor) | İki adımlı doğrulama yöntemleri | 4 |
| [`USER_LOGIN_AUTH_CHALLENGE`](#user_login_auth_challenge) | İki adımlı doğrulama istekleri | 6 |
| [`USER_AUTHENTICATION_EVENT`](#user_authentication_event) | Kimlik doğrulama olayları | 5 |
| [`USER_LOGIN_SECURITY_GROUP`](#user_login_security_group) | Kullanıcının yetki grupları | 4 |
| [`SECURITY_GROUP`](#security_group) | Yetki grupları | 3 |
| [`SECURITY_GROUP_PERMISSION`](#security_group_permission) | Yetki grubunun izinleri | 4 |
| [`SECURITY_PERMISSION`](#security_permission) | İzin tanımları | 2 |
| [`PROTECTED_VIEW`](#protected_view) | Aşırı isteğe karşı korunan sayfalar | 5 |
| [`TARPITTED_LOGIN_VIEW`](#tarpitted_login_view) | Geçici engellenen kullanıcı sayfaları | 3 |
| [`X509_ISSUER_PROVISION`](#x509_issuer_provision) | Güvenilen sertifika sağlayıcıları | 8 |
| [`JOB_SANDBOX`](#job_sandbox) | Zamanlanmış ve arka planda çalışan işler | 22 |
| [`JOB_MANAGER_LOCK`](#job_manager_lock) | İş zamanlayıcı kilitleri | 8 |
| [`RECURRENCE_INFO`](#recurrence_info) | Tekrarlama bilgileri | 3 |
| [`RECURRENCE_RULE`](#recurrence_rule) | Tekrarlama kuralları | 3 |
| [`RUNTIME_DATA`](#runtime_data) | Arka plan işlerinin verileri | 2 |
| [`TEMPORAL_EXPRESSION`](#temporal_expression) | Zaman ifadeleri (tekrarlama) | 2 |
| [`TEMPORAL_EXPRESSION_ASSOC`](#temporal_expression_assoc) | Birleştirilen zaman ifadeleri | 2 |
| [`SERVICE_SEMAPHORE`](#service_semaphore) | Servis kilitleri | 3 |
| [`JOB_TRACKER`](#job_tracker) | Birden çok kayıt üzerinde çalışan işlerin takibi | 12 |
| [`TRACKED_JOB_RESULT`](#tracked_job_result) | İzlenen işlerin sonuçları | 2 |
| [`SHORTENED_PATH`](#shortened_path) | Kısaltılmış adresler | 4 |
| [`VISIT`](#visit) | Web ziyaretleri | 18 |
| [`VISITOR`](#visitor) | Web ziyaretçileri | 2 |
| [`SERVER_HIT`](#server_hit) | Sayfa istekleri | 12 |
| [`SERVER_HIT_BIN`](#server_hit_bin) | Sayfa isteklerinin toplu istatistiği | 11 |
| [`SERVER_HIT_TYPE`](#server_hit_type) | İstek türleri | 2 |
| [`USER_AGENT`](#user_agent) | Tarayıcı bilgileri | 6 |
| [`USER_AGENT_TYPE`](#user_agent_type) | Tarayıcı bilgisi türleri | 2 |
| [`BROWSER_TYPE`](#browser_type) | Tarayıcı türleri | 3 |
| [`PLATFORM_TYPE`](#platform_type) | İşletim sistemi türleri | 3 |
| [`PROTOCOL_TYPE`](#protocol_type) | Protokol türleri | 2 |
| [`USER_AGENT_METHOD_TYPE`](#user_agent_method_type) | İstek yöntemi türleri | 2 |
| [`WEB_SITE`](#web_site) | Web siteleri | 9 |
| [`WEB_SITE_CONTENT_TYPE`](#web_site_content_type) | Web sitesi içeriği türleri | 4 |
| [`WEB_PAGE`](#web_page) | Web sayfaları | 3 |
| [`ENTITY_GROUP`](#entity_group) | Eşitlemedeki tablo grupları | 2 |
| [`ENTITY_GROUP_ENTRY`](#entity_group_entry) | Gruptaki tablolar | 3 |
| [`ENTITY_SYNC`](#entity_sync) | Veri eşitleme tanımları | 3 |
| [`ENTITY_SYNC_HISTORY`](#entity_sync_history) | Veri eşitleme geçmişi | 5 |
| [`ENTITY_SYNC_INCLUDE`](#entity_sync_include) | Eşitlenen tablolar | 3 |
| [`ENTITY_SYNC_INCLUDE_GROUP`](#entity_sync_include_group) | Eşitlenen tablo grupları | 2 |
| [`ENTITY_SYNC_REMOVE`](#entity_sync_remove) | Eşitlemede silinen kayıtlar | 2 |
| [`ENTITY_AUDIT_LOG`](#entity_audit_log) | Alan değişikliklerinin izi | 9 |
| [`ENTITY_KEY_STORE`](#entity_key_store) | Şifreleme anahtarlarının kaydı | 2 |
| [`SEQUENCE_VALUE_ITEM`](#sequence_value_item) | Numaratörler: sıradaki kayıt numaraları | 2 |
| [`JAVA_RESOURCE`](#java_resource) | Java kaynakları | 2 |
| [`TENANT`](#tenant) | Çok kiracılı kurulumda kiracılar | 3 |
| [`TENANT_DATA_SOURCE`](#tenant_data_source) | Kiracının veritabanı bağlantısı | 3 |
| [`TENANT_DOMAIN_NAME`](#tenant_domain_name) | Kiracının alan adları | 2 |
| [`COMPONENT`](#component) | Yüklü bileşenler | 2 |
| [`TENANT_COMPONENT`](#tenant_component) | Kiracının bileşenleri | 3 |
| [`CATALINA_SESSION`](#catalina_session) | Web sunucusu oturumları | 5 |
| [`TENANT_KEY_ENCRYPTING_KEY`](#tenant_key_encrypting_key) | Kiracı anahtar şifreleme kayıtları | 2 |

## USER_LOGIN

Kullanıcı hesapları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `USER_LOGIN_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `USER_LOGIN_ID` | varchar | 255 | Kaydın kodu (birincil anahtar) |
| `CURRENT_PASSWORD` | varchar | 255 | Parola özeti (geri çevrilemez) |
| `PASSWORD_HINT` | varchar | 255 | Parola ipucu |
| `IS_SYSTEM` | char | 1 | Sistem kullanıcısı mı? (`Y`, `N`) |
| `ENABLED` | char | 1 | Etkin mi? (`Y`, `N`) |
| `HAS_LOGGED_OUT` | char | 1 | Çıkış yaptı mı? (`Y`, `N`) |
| `REQUIRE_PASSWORD_CHANGE` | char | 1 | Parola değişikliği zorunlu mu? (`Y`, `N`) |
| `LAST_CURRENCY_UOM` | varchar | 20 | Son para birimi |
| `LAST_LOCALE` | varchar | 10 | Son kullanılan dil |
| `LAST_TIME_ZONE` | varchar | 60 | Son saat dilimi |
| `DISABLED_DATE_TIME` | timestamptz |  | Kapatılma zamanı |
| `SUCCESSIVE_FAILED_LOGINS` | numeric | 20,0 | Art arda başarısız giriş sayısı |
| `DISABLED_BY` | varchar | 255 | Kapatan |

## USER_LOGIN_HISTORY

Oturum açma geçmişi

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `USER_LOGIN_ID + FROM_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `USER_LOGIN_ID` | varchar | 255 | Kullanıcı |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `VISIT_ID` | varchar | 20 | Ziyaret |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |
| `PASSWORD_USED` | varchar | 255 | Kullanılan parola (yalnızca ayarda açıksa) |
| `SUCCESSFUL_LOGIN` | char | 1 | Giriş başarılı mı? (`Y`, `N`) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `USER_LOGIN_ID` | [`USER_LOGIN`](#user_login) | USER_LOGIN_ID ile eşleşir |

## USER_LOGIN_PASSWORD_HISTORY

Parola değişikliği geçmişi

**Birincil anahtar:** `USER_LOGIN_ID + FROM_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `USER_LOGIN_ID` | varchar | 255 | Kullanıcı |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |
| `CURRENT_PASSWORD` | varchar | 255 | Parola özeti (geri çevrilemez) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `USER_LOGIN_ID` | [`USER_LOGIN`](#user_login) | USER_LOGIN_ID ile eşleşir |

## USER_LOGIN_SESSION

Kullanıcının oturum verileri

**Birincil anahtar:** `USER_LOGIN_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `USER_LOGIN_ID` | varchar | 255 | Kullanıcı |
| `SAVED_DATE` | timestamptz |  | Kayıt zamanı |
| `SESSION_DATA` | text |  | Oturum verisi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `USER_LOGIN_ID` | [`USER_LOGIN`](#user_login) | USER_LOGIN_ID ile eşleşir |

## USER_LOGIN_AUTH_FACTOR

İki adımlı doğrulama yöntemleri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `FACTOR_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `FACTOR_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `USER_LOGIN_ID` | varchar | 255 | Kullanıcı |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `USER_LOGIN_ID` | [`USER_LOGIN`](#user_login) | USER_LOGIN_ID ile eşleşir |

## USER_LOGIN_AUTH_CHALLENGE

İki adımlı doğrulama istekleri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `CHALLENGE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CHALLENGE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `USER_LOGIN_ID` | varchar | 255 | Kullanıcı |
| `ATTEMPT_COUNT` | numeric | 20,0 | Deneme sayısı |
| `CREATED_DATE` | timestamptz |  | Oluşturma tarihi |
| `EXPIRES_DATE` | timestamptz |  | Son geçerlilik zamanı |
| `VERIFIED_DATE` | timestamptz |  | Doğrulanma zamanı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `USER_LOGIN_ID` | [`USER_LOGIN`](#user_login) | USER_LOGIN_ID ile eşleşir |

## USER_AUTHENTICATION_EVENT

Kimlik doğrulama olayları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `AUTHENTICATION_EVENT_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AUTHENTICATION_EVENT_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `USER_LOGIN_ID` | varchar | 255 | Kullanıcı |
| `EVENT_TYPE` | varchar | 60 | Olay türü |
| `EVENT_REASON` | varchar | 255 | Olay nedeni |
| `EVENT_DATE` | timestamptz |  | Olay tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `USER_LOGIN_ID` | [`USER_LOGIN`](#user_login) | USER_LOGIN_ID ile eşleşir |

## USER_LOGIN_SECURITY_GROUP

Kullanıcının yetki grupları

**Birincil anahtar:** `USER_LOGIN_ID + GROUP_ID + FROM_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `USER_LOGIN_ID` | varchar | 255 | Kullanıcı |
| `GROUP_ID` | varchar | 20 | Grup kodu |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `USER_LOGIN_ID` | [`USER_LOGIN`](#user_login) | USER_LOGIN_ID ile eşleşir |
| `GROUP_ID` | [`SECURITY_GROUP`](#security_group) | GROUP_ID ile eşleşir |

## SECURITY_GROUP

Yetki grupları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `GROUP_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `GROUP_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `GROUP_NAME` | varchar | 255 | Grup adı |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## SECURITY_GROUP_PERMISSION

Yetki grubunun izinleri

**Birincil anahtar:** `GROUP_ID + PERMISSION_ID + FROM_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `GROUP_ID` | varchar | 20 | Grup kodu |
| `PERMISSION_ID` | varchar | 60 | İzin kodu |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `GROUP_ID` | [`SECURITY_GROUP`](#security_group) | GROUP_ID ile eşleşir |
| `PERMISSION_ID` | [`SECURITY_PERMISSION`](#security_permission) | PERMISSION_ID ile eşleşir |

## SECURITY_PERMISSION

İzin tanımları

**Birincil anahtar:** `PERMISSION_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PERMISSION_ID` | varchar | 60 | Kaydın kodu (birincil anahtar) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## PROTECTED_VIEW

Aşırı isteğe karşı korunan sayfalar

**Birincil anahtar:** `GROUP_ID + VIEW_NAME_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `GROUP_ID` | varchar | 20 | Grup kodu |
| `VIEW_NAME_ID` | varchar | 60 | Sayfa adı |
| `MAX_HITS` | numeric | 20,0 | En çok istek sayısı |
| `MAX_HITS_DURATION` | numeric | 20,0 | İsteklerin sayıldığı süre (sn) |
| `TARPIT_DURATION` | numeric | 20,0 | Engelleme süresi (sn) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `GROUP_ID` | [`SECURITY_GROUP`](#security_group) | GROUP_ID ile eşleşir |

## TARPITTED_LOGIN_VIEW

Geçici engellenen kullanıcı sayfaları

**Birincil anahtar:** `VIEW_NAME_ID + USER_LOGIN_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `VIEW_NAME_ID` | varchar | 60 | Sayfa adı |
| `USER_LOGIN_ID` | varchar | 255 | Kullanıcı |
| `TARPIT_RELEASE_DATE_TIME` | numeric | 20,0 | Engelin kalkacağı zaman |

## X509_ISSUER_PROVISION

Güvenilen sertifika sağlayıcıları

**Birincil anahtar:** `CERT_PROVISION_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CERT_PROVISION_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `COMMON_NAME` | varchar | 255 | Sertifikadaki ad |
| `ORGANIZATIONAL_UNIT` | varchar | 255 | Birim |
| `ORGANIZATION_NAME` | varchar | 255 | Kuruluş adı |
| `CITY_LOCALITY` | varchar | 255 | Şehir |
| `STATE_PROVINCE` | varchar | 255 | İl veya eyalet |
| `COUNTRY` | varchar | 255 | Ülke |
| `SERIAL_NUMBER` | varchar | 255 | Seri numarası |

## JOB_SANDBOX

Zamanlanmış ve arka planda çalışan işler

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `JOB_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `JOB_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `JOB_NAME` | varchar | 100 | İş adı |
| `RUN_TIME` | timestamptz |  | Çalışacağı zaman |
| `PRIORITY` | numeric | 20,0 | Öncelik |
| `POOL_ID` | varchar | 100 | İş havuzu |
| `STATUS_ID` | varchar | 20 | Durum kodu |
| `PARENT_JOB_ID` | varchar | 20 | Üst iş |
| `PREVIOUS_JOB_ID` | varchar | 20 | Önceki iş |
| `SERVICE_NAME` | varchar | 100 | Çalıştırılan servis |
| `MAX_RETRY` | numeric | 20,0 | En çok yeniden deneme |
| `CURRENT_RETRY_COUNT` | numeric | 20,0 | Yapılan deneme sayısı |
| `AUTH_USER_LOGIN_ID` | varchar | 255 | Yetkisi kullanılan kullanıcı |
| `RUN_AS_USER` | varchar | 255 | Adına çalışılan kullanıcı |
| `RUNTIME_DATA_ID` | varchar | 20 | Çalışma verisi kaydı |
| `RECURRENCE_INFO_ID` | varchar | 20 | Tekrarlama bilgisi |
| `TEMP_EXPR_ID` | varchar | 20 | Zaman ifadesi |
| `RUN_BY_INSTANCE_ID` | varchar | 20 | Çalıştıran sunucu |
| `START_DATE_TIME` | timestamptz |  | Başlama zamanı |
| `FINISH_DATE_TIME` | timestamptz |  | Bitiş zamanı |
| `CANCEL_DATE_TIME` | timestamptz |  | İptal zamanı |
| `JOB_RESULT` | varchar | 255 | İşin sonucu |
| `RECURRENCE_TIME_ZONE` | varchar | 60 | Tekrarlama saat dilimi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `RECURRENCE_INFO_ID` | [`RECURRENCE_INFO`](#recurrence_info) | RECURRENCE_INFO_ID ile eşleşir |
| `TEMP_EXPR_ID` | [`TEMPORAL_EXPRESSION`](#temporal_expression) | TEMP_EXPR_ID ile eşleşir |
| `RUNTIME_DATA_ID` | [`RUNTIME_DATA`](#runtime_data) | RUNTIME_DATA_ID ile eşleşir |
| `AUTH_USER_LOGIN_ID` | [`USER_LOGIN`](#user_login) | USER_LOGIN_ID ile eşleşir |
| `RUN_AS_USER` | [`USER_LOGIN`](#user_login) | USER_LOGIN_ID ile eşleşir |
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | STATUS_ID ile eşleşir |

## JOB_MANAGER_LOCK

İş zamanlayıcı kilitleri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `INSTANCE_ID + FROM_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |
| `REASON_ENUM_ID` | varchar | 20 | Neden |
| `COMMENTS` | varchar | 255 | Yorum |
| `CREATED_DATE` | timestamptz |  | Oluşturma tarihi |
| `CREATED_BY_USER_LOGIN` | varchar | 255 | Oluşturan kullanıcı |
| `LAST_MODIFIED_DATE` | timestamptz |  | Son değişiklik tarihi |
| `LAST_MODIFIED_BY_USER_LOGIN` | varchar | 255 | Son değiştiren kullanıcı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `REASON_ENUM_ID` | [`ENUMERATION`](23-ortak.md#enumeration) | ENUM_ID ile eşleşir |

## RECURRENCE_INFO

Tekrarlama bilgileri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `RECURRENCE_INFO_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `RECURRENCE_INFO_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `START_DATE_TIME` | timestamptz |  | Başlama zamanı |
| `RECURRENCE_RULE_ID` | varchar | 20 | Tekrarlama kuralı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `RECURRENCE_RULE_ID` | [`RECURRENCE_RULE`](#recurrence_rule) | RECURRENCE_RULE_ID ile eşleşir |

## RECURRENCE_RULE

Tekrarlama kuralları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `RECURRENCE_RULE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `RECURRENCE_RULE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `FREQUENCY` | varchar | 60 | Sıklık |
| `COUNT_NUMBER` | numeric | 20,0 | Yineleme sayısı |

## RUNTIME_DATA

Arka plan işlerinin verileri

**Birincil anahtar:** `RUNTIME_DATA_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `RUNTIME_DATA_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `RUNTIME_INFO` | text |  | Çalışma verisi |

## TEMPORAL_EXPRESSION

Zaman ifadeleri (tekrarlama)

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `TEMP_EXPR_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TEMP_EXPR_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## TEMPORAL_EXPRESSION_ASSOC

Birleştirilen zaman ifadeleri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `FROM_TEMP_EXPR_ID + TO_TEMP_EXPR_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `FROM_TEMP_EXPR_ID` | varchar | 20 | Üst zaman ifadesi |
| `TO_TEMP_EXPR_ID` | varchar | 20 | Alt zaman ifadesi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `FROM_TEMP_EXPR_ID` | [`TEMPORAL_EXPRESSION`](#temporal_expression) | TEMP_EXPR_ID ile eşleşir |
| `TO_TEMP_EXPR_ID` | [`TEMPORAL_EXPRESSION`](#temporal_expression) | TEMP_EXPR_ID ile eşleşir |

## SERVICE_SEMAPHORE

Servis kilitleri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `SERVICE_NAME`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SERVICE_NAME` | varchar | 100 | Kaydın kodu (birincil anahtar) |
| `LOCKED_BY_INSTANCE_ID` | varchar | 20 | Kilitleyen sunucu |
| `LOCK_TIME` | timestamptz |  | Kilitlenme zamanı |

## JOB_TRACKER

Birden çok kayıt üzerinde çalışan işlerin takibi

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `JOB_TRACKER_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `JOB_TRACKER_ID` | varchar | 255 | Kaydın kodu (birincil anahtar) |
| `SERVICE_NAME` | varchar | 255 | Çalıştırılan servis |
| `RUNTIME_DATA_ID` | varchar | 20 | Çalışma verisi kaydı |
| `STATUS_ID` | varchar | 20 | Durum kodu |
| `RUN_AS_USER` | varchar | 255 | Adına çalışılan kullanıcı |
| `START_DATE` | timestamptz |  | Başlangıç tarihi |
| `COMPLETION_DATE` | timestamptz |  | Tamamlanma tarihi |
| `CANCEL_DATE` | timestamptz |  | İptal tarihi |
| `CREATED_DATE` | timestamptz |  | Oluşturma tarihi |
| `CREATED_BY_USER_LOGIN` | varchar | 255 | Oluşturan kullanıcı |
| `LAST_MODIFIED_DATE` | timestamptz |  | Son değişiklik tarihi |
| `LAST_MODIFIED_BY_USER_LOGIN` | varchar | 255 | Son değiştiren kullanıcı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | STATUS_ID ile eşleşir |

## TRACKED_JOB_RESULT

İzlenen işlerin sonuçları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `JOB_TRACKER_ID + JOB_TRACKER_RESULT_SEQ_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `RESULT_MESSAGE` | varchar | 255 | Sonuç mesajı |
| `RESULT_CODE` | varchar | 255 | Sonuç kodu |

## SHORTENED_PATH

Kısaltılmış adresler

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `SHORTENED_PATH`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SHORTENED_PATH` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `ORIGINAL_PATH` | text |  | Asıl yol |
| `CREATED_DATE` | timestamptz |  | Oluşturma tarihi |
| `CREATED_BY_USER_LOGIN` | varchar | 255 | Oluşturan kullanıcı |

## VISIT

Web ziyaretleri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `VISIT_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `VISIT_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `VISITOR_ID` | varchar | 20 | Ziyaretçi |
| `USER_LOGIN_ID` | varchar | 255 | Kullanıcı |
| `SESSION_ID` | varchar | 255 | Oturum kimliği |
| `SERVER_IP_ADDRESS` | varchar | 20 | Sunucunun IP adresi |
| `SERVER_HOST_NAME` | varchar | 255 | Sunucu adı |
| `WEBAPP_NAME` | varchar | 60 | Uygulama adı |
| `INITIAL_LOCALE` | varchar | 60 | İlk dil |
| `INITIAL_REQUEST` | varchar | 2000 | İlk istek |
| `INITIAL_REFERRER` | varchar | 2000 | Geldiği sayfa |
| `INITIAL_USER_AGENT` | varchar | 255 | Tarayıcı bilgisi |
| `USER_AGENT_ID` | varchar | 20 | Tarayıcı bilgisi |
| `CLIENT_IP_ADDRESS` | varchar | 60 | Ziyaretçinin IP adresi |
| `CLIENT_HOST_NAME` | varchar | 255 | Ziyaretçinin bilgisayar adı |
| `CLIENT_USER` | varchar | 60 | Ziyaretçi kullanıcı adı |
| `COOKIE` | varchar | 60 | Çerez |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `VISITOR_ID` | [`VISITOR`](#visitor) | VISITOR_ID ile eşleşir |
| `USER_AGENT_ID` | [`USER_AGENT`](#user_agent) | USER_AGENT_ID ile eşleşir |

## VISITOR

Web ziyaretçileri

**Birincil anahtar:** `VISITOR_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `VISITOR_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `USER_LOGIN_ID` | varchar | 255 | Kullanıcı |

## SERVER_HIT

Sayfa istekleri

**Birincil anahtar:** `VISIT_ID + CONTENT_ID + HIT_START_DATE_TIME + HIT_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `VISIT_ID` | varchar | 20 | Ziyaret |
| `CONTENT_ID` | varchar | 255 | İçerik |
| `HIT_START_DATE_TIME` | timestamptz |  | İstek zamanı |
| `HIT_TYPE_ID` | varchar | 20 | Tür kodu |
| `NUM_OF_BYTES` | numeric | 20,0 | Boyut (bayt) |
| `RUNNING_TIME_MILLIS` | numeric | 20,0 | Çalışma süresi (ms) |
| `USER_LOGIN_ID` | varchar | 255 | Kullanıcı |
| `STATUS_ID` | varchar | 20 | Durum kodu |
| `REQUEST_URL` | varchar | 2000 | İstenen adres |
| `REFERRER_URL` | varchar | 2000 | Geldiği adres |
| `SERVER_IP_ADDRESS` | varchar | 20 | Sunucunun IP adresi |
| `SERVER_HOST_NAME` | varchar | 255 | Sunucu adı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `HIT_TYPE_ID` | [`SERVER_HIT_TYPE`](#server_hit_type) | HIT_TYPE_ID ile eşleşir |
| `VISIT_ID` | [`VISIT`](#visit) | VISIT_ID ile eşleşir |

## SERVER_HIT_BIN

Sayfa isteklerinin toplu istatistiği

**Birincil anahtar:** `SERVER_HIT_BIN_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SERVER_HIT_BIN_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `CONTENT_ID` | varchar | 255 | İçerik |
| `HIT_TYPE_ID` | varchar | 20 | Tür kodu |
| `SERVER_IP_ADDRESS` | varchar | 20 | Sunucunun IP adresi |
| `SERVER_HOST_NAME` | varchar | 255 | Sunucu adı |
| `BIN_START_DATE_TIME` | timestamptz |  | Aralık başlangıcı |
| `BIN_END_DATE_TIME` | timestamptz |  | Aralık bitişi |
| `NUMBER_HITS` | numeric | 20,0 | İstek sayısı |
| `TOTAL_TIME_MILLIS` | numeric | 20,0 | Toplam süre (ms) |
| `MIN_TIME_MILLIS` | numeric | 20,0 | En kısa süre (ms) |
| `MAX_TIME_MILLIS` | numeric | 20,0 | En uzun süre (ms) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `HIT_TYPE_ID` | [`SERVER_HIT_TYPE`](#server_hit_type) | HIT_TYPE_ID ile eşleşir |

## SERVER_HIT_TYPE

İstek türleri

**Birincil anahtar:** `HIT_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `HIT_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## USER_AGENT

Tarayıcı bilgileri

**Birincil anahtar:** `USER_AGENT_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `USER_AGENT_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `BROWSER_TYPE_ID` | varchar | 20 | Tarayıcı türü |
| `PLATFORM_TYPE_ID` | varchar | 20 | İşletim sistemi türü |
| `PROTOCOL_TYPE_ID` | varchar | 20 | Protokol türü |
| `USER_AGENT_TYPE_ID` | varchar | 20 | Tarayıcı bilgisi türü |
| `USER_AGENT_METHOD_TYPE_ID` | varchar | 20 | Tür kodu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BROWSER_TYPE_ID` | [`BROWSER_TYPE`](#browser_type) | BROWSER_TYPE_ID ile eşleşir |
| `PLATFORM_TYPE_ID` | [`PLATFORM_TYPE`](#platform_type) | PLATFORM_TYPE_ID ile eşleşir |
| `PROTOCOL_TYPE_ID` | [`PROTOCOL_TYPE`](#protocol_type) | PROTOCOL_TYPE_ID ile eşleşir |
| `USER_AGENT_TYPE_ID` | [`USER_AGENT_TYPE`](#user_agent_type) | USER_AGENT_TYPE_ID ile eşleşir |
| `USER_AGENT_METHOD_TYPE_ID` | [`USER_AGENT_METHOD_TYPE`](#user_agent_method_type) | USER_AGENT_METHOD_TYPE_ID ile eşleşir |

## USER_AGENT_TYPE

Tarayıcı bilgisi türleri

**Birincil anahtar:** `USER_AGENT_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `USER_AGENT_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## BROWSER_TYPE

Tarayıcı türleri

**Birincil anahtar:** `BROWSER_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BROWSER_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `BROWSER_NAME` | varchar | 100 | Tarayıcı adı |
| `BROWSER_VERSION` | varchar | 10 | Tarayıcı sürümü |

## PLATFORM_TYPE

İşletim sistemi türleri

**Birincil anahtar:** `PLATFORM_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PLATFORM_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PLATFORM_NAME` | varchar | 100 | İşletim sistemi adı |
| `PLATFORM_VERSION` | varchar | 10 | İşletim sistemi sürümü |

## PROTOCOL_TYPE

Protokol türleri

**Birincil anahtar:** `PROTOCOL_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PROTOCOL_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PROTOCOL_NAME` | varchar | 100 | Protokol adı |

## USER_AGENT_METHOD_TYPE

İstek yöntemi türleri

**Birincil anahtar:** `USER_AGENT_METHOD_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `USER_AGENT_METHOD_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## WEB_SITE

Web siteleri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `WEB_SITE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `WEB_SITE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `SITE_NAME` | varchar | 100 | Site adı |
| `HTTP_HOST` | varchar | 255 | HTTP sunucu adı |
| `HTTP_PORT` | varchar | 10 | HTTP bağlantı noktası |
| `HTTPS_HOST` | varchar | 255 | HTTPS sunucu adı |
| `HTTPS_PORT` | varchar | 10 | HTTPS bağlantı noktası |
| `ENABLE_HTTPS` | char | 1 | HTTPS açık mı? (`Y`, `N`) |
| `VISUAL_THEME_SET_ID` | varchar | 20 | Tema grubu |
| `IS_DEFAULT` | char | 1 | Varsayılan mı? (`Y`, `N`) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `VISUAL_THEME_SET_ID` | [`VISUAL_THEME_SET`](23-ortak.md#visual_theme_set) | VISUAL_THEME_SET_ID ile eşleşir |

## WEB_SITE_CONTENT_TYPE

Web sitesi içeriği türleri

**Birincil anahtar:** `WEB_SITE_CONTENT_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `WEB_SITE_CONTENT_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `DESCRIPTION` | varchar | 255 | Açıklama |
| `PARENT_TYPE_ID` | varchar | 20 | Üst tür |
| `HAS_TABLE` | char | 1 | Ayrı tablosu var mı? (`Y`, `N`) |

## WEB_PAGE

Web sayfaları

**Birincil anahtar:** `WEB_PAGE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `WEB_PAGE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PAGE_NAME` | varchar | 100 | Sayfa adı |
| `WEB_SITE_ID` | varchar | 20 | Web sitesi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `WEB_SITE_ID` | [`WEB_SITE`](#web_site) | WEB_SITE_ID ile eşleşir |

## ENTITY_GROUP

Eşitlemedeki tablo grupları

**Birincil anahtar:** `ENTITY_GROUP_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ENTITY_GROUP_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `ENTITY_GROUP_NAME` | varchar | 100 | Tablo grubunun adı |

## ENTITY_GROUP_ENTRY

Gruptaki tablolar

**Birincil anahtar:** `ENTITY_GROUP_ID + ENTITY_OR_PACKAGE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ENTITY_GROUP_ID` | varchar | 20 | Tablo grubu |
| `ENTITY_OR_PACKAGE` | varchar | 255 | Tablo veya paket adı |
| `APPL_ENUM_ID` | varchar | 20 | Uygulama biçimi (dahil, hariç) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ENTITY_GROUP_ID` | [`ENTITY_GROUP`](#entity_group) | ENTITY_GROUP_ID ile eşleşir |

## ENTITY_SYNC

Veri eşitleme tanımları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `ENTITY_SYNC_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ENTITY_SYNC_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `RUN_STATUS_ID` | varchar | 20 | Çalışma durumu |
| `LAST_SUCCESSFUL_SYNCH_TIME` | timestamptz |  | Son başarılı eşitleme zamanı |

## ENTITY_SYNC_HISTORY

Veri eşitleme geçmişi

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `ENTITY_SYNC_ID + START_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ENTITY_SYNC_ID` | varchar | 20 | Eşitleme tanımı |
| `START_DATE` | timestamptz |  | Başlangıç tarihi |
| `RUN_STATUS_ID` | varchar | 20 | Çalışma durumu |
| `LAST_SUCCESSFUL_SYNCH_TIME` | timestamptz |  | Son başarılı eşitleme zamanı |
| `RUNNING_TIME_MILLIS` | numeric | 20,0 | Çalışma süresi (ms) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ENTITY_SYNC_ID` | [`ENTITY_SYNC`](#entity_sync) | ENTITY_SYNC_ID ile eşleşir |

## ENTITY_SYNC_INCLUDE

Eşitlenen tablolar

**Birincil anahtar:** `ENTITY_SYNC_ID + ENTITY_OR_PACKAGE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ENTITY_SYNC_ID` | varchar | 20 | Eşitleme tanımı |
| `ENTITY_OR_PACKAGE` | varchar | 255 | Tablo veya paket adı |
| `APPL_ENUM_ID` | varchar | 20 | Uygulama biçimi (dahil, hariç) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ENTITY_SYNC_ID` | [`ENTITY_SYNC`](#entity_sync) | ENTITY_SYNC_ID ile eşleşir |

## ENTITY_SYNC_INCLUDE_GROUP

Eşitlenen tablo grupları

**Birincil anahtar:** `ENTITY_SYNC_ID + ENTITY_GROUP_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ENTITY_SYNC_ID` | varchar | 20 | Eşitleme tanımı |
| `ENTITY_GROUP_ID` | varchar | 20 | Tablo grubu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ENTITY_GROUP_ID` | [`ENTITY_GROUP`](#entity_group) | ENTITY_GROUP_ID ile eşleşir |
| `ENTITY_SYNC_ID` | [`ENTITY_SYNC`](#entity_sync) | ENTITY_SYNC_ID ile eşleşir |

## ENTITY_SYNC_REMOVE

Eşitlemede silinen kayıtlar

**Birincil anahtar:** `ENTITY_SYNC_REMOVE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ENTITY_SYNC_REMOVE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PRIMARY_KEY_REMOVED` | text |  | Silinen kaydın anahtarı |

## ENTITY_AUDIT_LOG

Alan değişikliklerinin izi

**Birincil anahtar:** `AUDIT_HISTORY_SEQ_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AUDIT_HISTORY_SEQ_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `CHANGED_ENTITY_NAME` | varchar | 255 | Değişen tablo (entity) adı |
| `CHANGED_FIELD_NAME` | varchar | 255 | Değişen alan |
| `PK_COMBINED_VALUE_TEXT` | varchar | 255 | Değişen kaydın anahtarı |
| `OLD_VALUE_TEXT` | varchar | 255 | Eski değer |
| `NEW_VALUE_TEXT` | varchar | 255 | Yeni değer |
| `CHANGED_DATE` | timestamptz |  | Değişiklik tarihi |
| `CHANGED_BY_INFO` | varchar | 255 | Değiştiren kullanıcı |
| `CHANGED_SESSION_INFO` | varchar | 255 | Oturum bilgisi |

## ENTITY_KEY_STORE

Şifreleme anahtarlarının kaydı

**Birincil anahtar:** `KEY_NAME`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `KEY_NAME` | varchar | 255 | Kaydın kodu (birincil anahtar) |
| `KEY_TEXT` | varchar | 255 | Anahtar metni (şifreli) |

## SEQUENCE_VALUE_ITEM

Numaratörler: sıradaki kayıt numaraları

**Birincil anahtar:** `SEQ_NAME`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SEQ_NAME` | varchar | 60 | Kaydın kodu (birincil anahtar) |
| `SEQ_ID` | numeric | 20,0 | Sıradaki numara |

## JAVA_RESOURCE

Java kaynakları

**Birincil anahtar:** `RESOURCE_NAME`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `RESOURCE_NAME` | varchar | 255 | Kaydın kodu (birincil anahtar) |
| `RESOURCE_VALUE` | bytea |  | Dosya yolu veya değer |

## TENANT

Çok kiracılı kurulumda kiracılar

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `TENANT_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TENANT_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `TENANT_NAME` | varchar | 100 | Kiracı adı |
| `DISABLED` | char | 1 | Kapalı mı? (`Y`, `N`) |

## TENANT_DATA_SOURCE

Kiracının veritabanı bağlantısı

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `TENANT_ID + ENTITY_GROUP_NAME`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TENANT_ID` | varchar | 20 | Kiracı |
| `ENTITY_GROUP_NAME` | varchar | 100 | Tablo grubunun adı |
| `JDBC_URI` | varchar | 255 | Veritabanı adresi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `TENANT_ID` | [`TENANT`](#tenant) | TENANT_ID ile eşleşir |

## TENANT_DOMAIN_NAME

Kiracının alan adları

**Birincil anahtar:** `DOMAIN_NAME`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DOMAIN_NAME` | varchar | 255 | Kaydın kodu (birincil anahtar) |
| `TENANT_ID` | varchar | 20 | Kiracı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `TENANT_ID` | [`TENANT`](#tenant) | TENANT_ID ile eşleşir |

## COMPONENT

Yüklü bileşenler

**Birincil anahtar:** `COMPONENT_NAME`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `COMPONENT_NAME` | varchar | 100 | Kaydın kodu (birincil anahtar) |
| `ROOT_LOCATION` | varchar | 255 | Kök klasör |

## TENANT_COMPONENT

Kiracının bileşenleri

**Birincil anahtar:** `COMPONENT_NAME + TENANT_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `COMPONENT_NAME` | varchar | 100 | Bileşen adı |
| `TENANT_ID` | varchar | 20 | Kiracı |
| `SEQUENCE_NUM` | numeric | 20,0 | Sıra numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `TENANT_ID` | [`TENANT`](#tenant) | TENANT_ID ile eşleşir |
| `COMPONENT_NAME` | [`COMPONENT`](#component) | COMPONENT_NAME ile eşleşir |

## CATALINA_SESSION

Web sunucusu oturumları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `SESSION_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SESSION_ID` | varchar | 60 | Kaydın kodu (birincil anahtar) |
| `SESSION_SIZE` | numeric | 20,0 | Oturum boyutu |
| `IS_VALID` | char | 1 | Geçerli mi? (`Y`, `N`) |
| `MAX_IDLE` | numeric | 20,0 | En uzun boşta kalma süresi (sn) |
| `LAST_ACCESSED` | numeric | 20,0 | Son erişim zamanı |

## TENANT_KEY_ENCRYPTING_KEY

Kiracı anahtar şifreleme kayıtları

**Birincil anahtar:** `TENANT_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TENANT_ID` | varchar | 20 | Kiracı |
| `KEK_TEXT` | varchar | 255 | Şifreleme anahtarı metni |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `TENANT_ID` | [`TENANT`](#tenant) | TENANT_ID ile eşleşir |
