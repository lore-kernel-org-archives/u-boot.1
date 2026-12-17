Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDFA4606A692
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 17:41:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Vob9YZ8M;
	dkim=pass (2048-bit key) header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256 header.s=20231125 header.b=IpONWXPG
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9D9C14110C;
	Thu, 17 Dec 2026 17:41:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FYKp5teTw89B; Thu, 17 Dec 2026 17:41:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E0BEB41103
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797529262;
	b=n4+yjt0hRMu7XxXiBDnA4GBVgC69P2b3WVHXPfhoTwuE8n83if+lx7Fq/W+6BB52qAeU
	 ej5Ty20eA0Dha1w42rfhM5XAteZ4aNVgByHp00lUsh7LPX22DImOhk5UvuEJJlOt05jAh
	 UvXaDxSf6OqYqUnO1BqQgofd6rmjHCPdpVFH3Bcv64MdNLi37IK/20SLy+SqslAU08D4X
	 9DXNumENPKsOsWxtu8GMDrz8VXLjPnLwbpAJhGsNumUgM4gn7C6DWh8VUxlPVA1tbG/ZI
	 VZS/6GIapJV6bB4yQyQIyiunBSFo9V9TIkt7F4n8xPpMjdhDYkU3A+SxbhIxjBanwSQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797529262;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Infomaniak-Routing:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=MSBshkBRDEN+DMjb5SNgetFSmuKF0jrhnxerxBTCq04=;
	b=bTIfEQCuVlrYUkR6m74xPgl6n7WeE7Xq/ETX5xnF/oZhK9ZVP2Mm0KrY4fQHj9pMMj8t
	 rOoVwPn/qX7hYY+18eWQ3o4LDfaisjfKU8IzwcWg+UG0SVkiKaIHeFt1MEEFUzqIMh6jF
	 Mlrug/iqsgiQxw4MD9eDP10TxyrbOJD7IMeJoxoyPhvQ/7h9fHTlpI6gEA1A+tIOk2QX6
	 O2HSVHc1ieYDX2GQcAKAVwATEwVdtbi7iUDaFb8voxffOcTRndqLLBugYJuPcG/TNvBG9
	 z+bMe3ZZUnfSHLFK4cvlfDUVWYxrtKczwhAGpCxEx0KjSqZqCMfsunlyOckZrt2LzNQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797529262;
	bh=MSBshkBRDEN+DMjb5SNgetFSmuKF0jrhnxerxBTCq04=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Vob9YZ8Mfb6Vomt54CYhZi2NaCLbuDnoRf5JPWqIP4A7GgGarJdidLdr9FHrY6G8S
	 JIh6WjXE+8hl528khEduHqayjJgGeLknsPvseojCK4RA//cFtxwDKLNY6gBM0znEkU
	 PSgi18ZcD/QD6u4fiVWItJxUMCwHBqRwPO4OjMwVKoFOsm+19IjYLLslLxo24nZOJK
	 pGAQRutiA90wZaugrcsYKzRJ9HYI2OeCcWeb9yTx9b/NnqlqyU0L3Z0r7giXpWRN1z
	 BgDaHJpWMJ7JLDkuEm2JZEP9R82yJ1JOXR9TsyeUqDM6OXFdKibLZhu/wLnP6iEfNg
	 RxgaxCHdNv3Yg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E0BEB41103;
	Thu, 17 Dec 2026 17:41:01 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id A8644D3
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 17:40:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 9A42460F56
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 17:40:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7XrRxPAyW9Ty for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 17:40:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4054660B97
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=185.125.25.8
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.125.25.8;
 helo=smtp-1908.mail.infomaniak.ch; envelope-from=foss+uboot@0leil.net;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=0leil.net
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256
 header.s=20231125 header.b=IpONWXPG
Received: from smtp-1908.mail.infomaniak.ch (smtp-1908.mail.infomaniak.ch
 [185.125.25.8])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 4054660B97
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 17:40:53 +0000 (UTC)
Received: from smtp-3-0000.mail.infomaniak.ch (unknown
 [IPv6:2001:1600:4:17::246b])
 by smtp-3-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jqykC70CJz1B0R;
 Thu, 17 Dec 2026 18:40:51 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=0leil.net;
 s=20231125; t=1797529251;
 bh=MSBshkBRDEN+DMjb5SNgetFSmuKF0jrhnxerxBTCq04=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
 b=IpONWXPGON4zEPzhoFGiK/RrgZ+2xqCTqrAaqBoU+VMVM+oNHC/7/RIia9gant5ri
 X+3ZGpXI0pQ/KpFkDgHJkkoBLbOikM6hOr1NBk6UJ6h/dELNZlYuRdmUld0qx6grCo
 usl/m4Ms0n0FydPMKayJoRY10u2JA0FRFXO92Cy9+H2UTvyn/0sYrP1ubxCjAkQkvF
 BPobx2M5uUpBibioJarEUY9nMx6IMVbbsJ/89wPdb666yOEHYjZ8mWx8O3pJOu5vOT
 OMRe/giEa9xFr2eOeItoJZ4J+KTTLDET0JDxJ1Ag4gnGr6uPmgp0IXIe55+e8eliT8
 DLY1BDh4lj3wg==
Received: from unknown by smtp-3-0000.mail.infomaniak.ch (Postfix) with ESMTPA
 id 4jqykB3HQzzdlv; Thu, 17 Dec 2026 18:40:50 +0100 (CET)
From: Quentin Schulz <foss+uboot@0leil.net>
Date: Thu, 17 Dec 2026 18:40:27 +0100
Subject: [PATCH next RFC 2/7] lib: rsa: add support for OpenSSL providers
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-openssl-providers-v1-2-c507643fc201@cherry.de>
References: <20261217-openssl-providers-v1-0-c507643fc201@cherry.de>
In-Reply-To: <20261217-openssl-providers-v1-0-c507643fc201@cherry.de>
To: u-boot@lists.u-boot-project.org
Cc: Alper Nebi Yasak <alpernebiyasak@gmail.com>, 
 Tom Rini <trini@konsulko.com>, James Hilliard <james.hilliard1@gmail.com>, 
 Aristo Chen <aristo.chen@canonical.com>, Eddie Kovsky <ekovsky@redhat.com>, 
 Suraj Kakade <suraj.hanumantkakade@amd.com>, Yao Zi <me@ziyao.cc>, 
 Massimo Pegorer <massimo.pegorer+oss@gmail.com>, 
 Jiaxun Yang <jiaxun.yang@flygoat.com>, Greg Malysa <malysagreg@gmail.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>, 
 Johannes Schneider <johannes.schneider@leica-geosystems.com>
X-Mailer: b4 0.17-dev
X-Infomaniak-Routing: alpha
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Quentin Schulz <quentin.schulz@cherry.de>

OpenSSL 3.x has deprecated support for engines for using HSM, in favour
of providers, and OpenSSL 4.x has removed support for engines. If one
wants to sign with HSM, they probably should really start thinking about
using providers. OpenSSL 3.5, the last supported 3.x version, will be
end of life in April 2030 so there's still *some* time to switch. But
let's have U-Boot support providers so that's one fewer hurdle.

Providers are set up and used via the OpenSSL STORE API which also
supports plain files, either explicitly via the file: URI prefix, or if
the URI looks like a path. This is making our life much easier because
it means we can have the same API in U-Boot to handle both signing with
files or providers.
However, U-Boot has some logic to derive the expected key filename from
one of fdt_add_pubkey/mkimage arguments, so we need to extend that logic
to providers such that we pass the correct URI to the STORE API. This
logic is essentially as follows:
- keydir does not contain a colon -> file path, else
- keydir does not contain a slash -> provider URI, else
- keydir contains a slash before a colon -> file path, else
- provider URI
This means that a key that used to be passed with some:path/key will not
work anymore and is required to be ./some:path/key instead. I believe
the benefits of not having to extend the U-Boot API like we've done for
engines outweigh this downside.

Providers can provide both a certificate and a public key, so when
requesting a public key from a provider, we try first to get a
certificate from which to derive a public key, failing that we try to
get a public key.

URI construction for filepaths for the STORE API matches what we've done
for the OpenSSL API without engine support. URI construction for PKCS11
URI construction for the STORE API matches what we've done for the
OpenSSL API with engine support, aside from the legacy keydir spec which
we don't need as there's no backward compatibility to deal with.

Note that OpenSSL 3.x is perfectly capable of supporting both providers
and engines at the same time, so the implementation takes care of that
by not disabling engine support if provider support is possible. For
OpenSSL versions/setups supporting both, using an engine will still
work, with no change in behavior or API. Once OpenSSL 3.x support can be
dropped, everything related to engines can be removed. We'll still need
to support the case without provider support as that's what LibreSSL
only supports.

Using a PKCS11 HSM is as simple as passing -k pkcs11: (note the trailing
colon) to mkimage or fdt_add_pubkey.

This is based on earlier work from Eddie Kovsky and Johannes Schneider
on the mailing list[1][2].

[1] https://lore.kernel.org/u-boot/20261029201348.730274-2-ekovsky@redhat.com/
[2] https://lore.kernel.org/u-boot/20261029201348.730274-4-ekovsky@redhat.com/
Cc: Eddie Kovsky <ekovsky@redhat.com>
Cc: Johannes Schneider <johannes.schneider@leica-geosystems.com>
Signed-off-by: Quentin Schulz <quentin.schulz@cherry.de>
---
 lib/rsa/rsa-sign.c | 362 +++++++++++++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 354 insertions(+), 8 deletions(-)

diff --git a/lib/rsa/rsa-sign.c b/lib/rsa/rsa-sign.c
index 6d689509484f..e491a14dbef0 100644
--- a/lib/rsa/rsa-sign.c
+++ b/lib/rsa/rsa-sign.c
@@ -20,6 +20,42 @@
 #include <openssl/ssl.h>
 #include <openssl/evp.h>
 #include <u-boot/openssl-engine.h>
+#if OPENSSL_VERSION_MAJOR >= 3
+# define OSSL_PROVIDER_SUPPORTED
+# include <err.h>
+# include <openssl/provider.h>
+# include <openssl/store.h>
+#endif
+
+#ifdef OSSL_PROVIDER_SUPPORTED
+#define ERR(cond, fmt, ...)				\
+	do {						\
+		bool __cond = (cond);			\
+		drain_openssl_errors(__LINE__, 0);	\
+		if (__cond) {				\
+			errx(1, fmt, ## __VA_ARGS__);	\
+		}					\
+	} while (0)
+
+static void drain_openssl_errors(int l, int silent)
+{
+	const char *file;
+	char buf[256];
+	int e, line;
+
+	if (ERR_peek_error() == 0)
+		return;
+	if (!silent)
+		fprintf(stderr, "At %s:%d:\n", __FILE__, l);
+
+	while ((e = ERR_peek_error_line(&file, &line))) {
+		ERR_error_string(e, buf);
+		if (!silent)
+			fprintf(stderr, "- SSL %s: %s:%d\n", buf, file, line);
+		ERR_get_error();
+	}
+}
+#endif
 
 static int rsa_err(const char *msg)
 {
@@ -33,15 +69,205 @@ static int rsa_err(const char *msg)
 }
 
 /**
- * rsa_pem_get_pub_key() - read a public key from a .crt file
+ * rsa_pem_get_pub_key() - read a public key from a .crt file or an OpenSSL provider
  *
- * @keydir:	Directory containins the key
- * @name	Name of key file (will have a .crt extension)
+ * If the linked OpenSSL does NOT support providers, only the following
+ * paragraph applies:
+ *
+ * keydir is the path to the folder with the certificate whose basename is the
+ * name argument (.crt extension is automatically added).
+ *
+ * If the linked OpenSSL supports providers, the rest of this help text applies.
+ *
+ * If keydir does not contain a colon, it is the path to the folder with the
+ * certificate whose basename is the name argument (.crt extension is
+ * automatically added).
+ *
+ * If keydir contains a colon, but it comes after a slash, the previous section
+ * applies.
+ *
+ * A. If keydir does not start with pkcs11:, keydir followed immediately by name
+ * (if specified, otherwise only keydir) is passed verbatim to the OpenSSL STORE
+ * API.
+ *
+ * If keydir starts with pkcs11:, if keydir contains either "object=" or "id=",
+ * then keydir followed by ';type=cert' will be passed to the OpenSSL STORE API.
+ * Otherwise, keydir will be followed by ';object=' followed by name, followed
+ * by ';type=cert'.
+ *
+ * B. The OpenSSL STORE API tries to find the file or a provider that can
+ * provide a certificate, and then extract a public key from it.
+ *
+ * If it does not, it goes back to A. and tries everything until B. with
+ * ';type=public' instead of ';type-cert', and tries to find a provider that can
+ * provide a public key.
+ *
+ * @keydir:	Directory containing the key or scheme for an OpenSSL provider.
+ * @name	Name of key file (.crt extension stripped) or argument to OpenSSL provider.
  * @evpp	Returns EVP_PKEY object, or NULL on failure
  * Return: 0 if ok, -ve on error (in which case *evpp will be set to NULL)
  */
 static int rsa_pem_get_pub_key(const char *keydir, const char *name, EVP_PKEY **evpp)
 {
+#ifdef OSSL_PROVIDER_SUPPORTED
+	char path[1024] = {0};
+	OSSL_STORE_CTX *store;
+	EVP_PKEY *key = NULL;
+	bool is_uri = false;
+	X509 *cert = NULL;
+	int ret = 0;
+
+	if (!evpp)
+		return -EINVAL;
+
+	*evpp = NULL;
+
+	if (keydir) {
+		const char *first_colon = strstr(keydir, ":");
+
+		if (first_colon) {
+			const char *first_slash = strstr(keydir, "/");
+
+			// provider:
+			if (!first_slash)
+				is_uri = true;
+			// provider:/id but not /some-path:dir
+			else if (first_colon < first_slash)
+				is_uri = true;
+		}
+	}
+
+	if (is_uri) {
+		const char *const pkcs11_schema = "pkcs11:";
+
+		if (!strncmp(pkcs11_schema, keydir, strlen(pkcs11_schema))) {
+			// Create URI for the PKCS11 provider
+			if (strstr(keydir, "object=") || strstr(keydir, "id="))
+				snprintf(path, sizeof(path), "%s;type=cert",
+					 keydir);
+			else
+				snprintf(path, sizeof(path),
+					 "%s;object=%s;type=cert",
+					 keydir, name);
+		} else {
+			// Create URI for specified provider from keydir+name
+			snprintf(path, sizeof(path), "%s%s",
+				 keydir, name ?: "");
+		}
+	} else if (keydir && name) {
+		snprintf(path, sizeof(path), "%s/%s.crt", keydir, name);
+	} else {
+		return -EINVAL;
+	}
+
+	store = OSSL_STORE_open(path, NULL, NULL, NULL, NULL);
+	ERR(!store, "OSSL_STORE_open");
+
+	/*
+	 * Only look for providers who provide a certificate.
+	 *
+	 * Failing to set this before OSSL_STORE_load() will make OpenSSL pass 0
+	 * as expected_type to the provider, which it should understand as
+	 * "any", but badly written providers may have forgotten to implement
+	 * that special case.
+	 * See https://docs.openssl.org/3.0/man3/OSSL_STORE_expect/#description
+	 */
+	ret = OSSL_STORE_expect(store, OSSL_STORE_INFO_CERT);
+	ERR(!ret, "OSSL_STORE_expect");
+
+	while (!OSSL_STORE_eof(store)) {
+		OSSL_STORE_INFO *info = OSSL_STORE_load(store);
+
+		if (!info) {
+			drain_openssl_errors(__LINE__, 0);
+			continue;
+		}
+		if (OSSL_STORE_INFO_get_type(info) == OSSL_STORE_INFO_CERT) {
+			cert = OSSL_STORE_INFO_get1_CERT(info);
+			ERR(!cert, "OSSL_STORE_INFO_get1_CERT");
+		}
+		OSSL_STORE_INFO_free(info);
+		if (cert)
+			break;
+	}
+	OSSL_STORE_close(store);
+
+	if (cert) {
+		/* Get the public key from the certificate. */
+		key = X509_get_pubkey(cert);
+		if (!key) {
+			rsa_err("Couldn't read public key\n");
+			ret = -EINVAL;
+		} else {
+			ret = 0;
+			*evpp = key;
+		}
+
+		X509_free(cert);
+
+		return ret;
+	}
+
+	/* No certificate found, try getting a public key directly */
+	/* TODO: support public key file, currently only supports providers */
+	if (is_uri) {
+		const char *const pkcs11_schema = "pkcs11:";
+
+		if (!strncmp(pkcs11_schema, keydir, strlen(pkcs11_schema))) {
+			// Create URI for the PKCS11 provider
+			if (strstr(keydir, "object=") || strstr(keydir, "id="))
+				snprintf(path, sizeof(path), "%s;type=public",
+					 keydir);
+			else
+				snprintf(path, sizeof(path),
+					 "%s;object=%s;type=public",
+					 keydir, name);
+		} else {
+			// Create URI for specified provider from keydir+name
+			snprintf(path, sizeof(path), "%s%s",
+				 keydir, name ?: "");
+		}
+	}
+
+	store = OSSL_STORE_open(path, NULL, NULL, NULL, NULL);
+	ERR(!store, "OSSL_STORE_open");
+
+	/*
+	 * Only look for providers who provide a public key.
+	 *
+	 * Failing to set this before OSSL_STORE_load() will make OpenSSL pass 0
+	 * as expected_type to the provider, which it should understand as
+	 * "any", but badly written providers may have forgotten to implement
+	 * that special case.
+	 * See https://docs.openssl.org/3.0/man3/OSSL_STORE_expect/#description
+	 */
+	ret = OSSL_STORE_expect(store, OSSL_STORE_INFO_PUBKEY);
+	ERR(!ret, "OSSL_STORE_expect");
+
+	while (!OSSL_STORE_eof(store)) {
+		OSSL_STORE_INFO *info = OSSL_STORE_load(store);
+
+		if (!info) {
+			drain_openssl_errors(__LINE__, 0);
+			continue;
+		}
+		if (OSSL_STORE_INFO_get_type(info) == OSSL_STORE_INFO_PUBKEY) {
+			key = OSSL_STORE_INFO_get1_PUBKEY(info);
+			ERR(!key, "OSSL_STORE_INFO_get1_PUBKEY");
+		}
+		OSSL_STORE_INFO_free(info);
+		if (key)
+			break;
+	}
+	OSSL_STORE_close(store);
+
+	if (!key)
+		return rsa_err("Failure loading public key");
+
+	*evpp = key;
+
+	return 0;
+#else
 	char path[1024];
 	EVP_PKEY *key = NULL;
 	X509 *cert;
@@ -87,6 +313,7 @@ err_pubkey:
 err_cert:
 	fclose(f);
 	return ret;
+#endif
 }
 
 /**
@@ -168,7 +395,7 @@ static int rsa_engine_get_pub_key(const char *keydir, const char *name,
  *
  * @keydir:	Directory containing the key (PEM file) or key prefix (engine)
  * @name	Name of key file (will have a .crt extension)
- * @engine	Engine to use
+ * @engine	Engine to use or NULL when using a provider
  * @evpp	Returns EVP_PKEY object, or NULL on failure
  * Return: 0 if ok, -ve on error (in which case *evpp will be set to NULL)
  */
@@ -181,16 +408,134 @@ static int rsa_get_pub_key(const char *keydir, const char *name,
 }
 
 /**
- * rsa_pem_get_priv_key() - read a private key from a .key file
+ * rsa_pem_get_priv_key() - read a private key from a .key file or an OpenSSL provider
  *
- * @keydir:	Directory containing the key
- * @name	Name of key file (will have a .key extension)
+ * If the linked OpenSSL does NOT support providers, only the following
+ * paragraph applies:
+ *
+ * keydir is the path to the folder with the private key whose basename is the
+ * name argument (.key extension is automatically added).
+ *
+ * If the linked OpenSSL supports providers, the rest of this help text applies.
+ *
+ * If keydir does not contain a colon, it is the path to the folder with the
+ * private key whose basename is the name argument (.key extension is
+ * automatically added).
+ *
+ * If keydir contains a colon, but it comes after a slash, the previous section
+ * applies.
+ *
+ * If keydir does not start with pkcs11:, keydir followed immediately by name
+ * (if specified, otherwise only keydir) is passed verbatim to the OpenSSL STORE
+ * API.
+ *
+ * If keydir starts with pkcs11:, if keydir contains either "object=" or "id=",
+ * then keydir followed by ';type=private' will be passed to the OpenSSL STORE
+ * API.
+ * Otherwise, keydir will be followed by ';object=' followed by name, followed
+ * by ';type=private'.
+ *
+ * The OpenSSL STORE API tries to find the file or a provider that can provide a
+ * private key.
+ * @keydir:	Directory containing the key or scheme for an OpenSSL provider
+ * @name	Name of key file (.key extension stripped) or argument to OpenSSL provider.
  * @evpp	Returns EVP_PKEY object, or NULL on failure
  * Return: 0 if ok, -ve on error (in which case *evpp will be set to NULL)
  */
 static int rsa_pem_get_priv_key(const char *keydir, const char *name,
 				const char *keyfile, EVP_PKEY **evpp)
 {
+#ifdef OSSL_PROVIDER_SUPPORTED
+	char path[1024] = {0};
+	EVP_PKEY *private_key = NULL;
+	OSSL_STORE_CTX *store;
+	bool is_uri = false;
+	int ret = 0;
+
+	if (!evpp)
+		return -EINVAL;
+
+	*evpp = NULL;
+
+	if (keydir) {
+		const char *first_colon = strstr(keydir, ":");
+
+		if (first_colon) {
+			const char *first_slash = strstr(keydir, "/");
+
+			// provider:
+			if (!first_slash)
+				is_uri = true;
+			// provider:/id but not /some-path:dir
+			else if (first_colon < first_slash)
+				is_uri = true;
+		}
+	}
+
+	if (is_uri) {
+		const char *const pkcs11_schema = "pkcs11:";
+
+		if (!strncmp(pkcs11_schema, keydir, strlen(pkcs11_schema))) {
+			// Create URI for the PKCS11 provider
+			if (strstr(keydir, "object=") || strstr(keydir, "id="))
+				snprintf(path, sizeof(path), "%s;type=private",
+					 keydir);
+			else
+				snprintf(path, sizeof(path),
+					 "%s;object=%s;type=private",
+					 keydir, name);
+		} else {
+			// Create URI for specified provider from keydir+name
+			snprintf(path, sizeof(path), "%s%s",
+				 keydir, name ?: "");
+		}
+	} else if (keydir && name) {
+		snprintf(path, sizeof(path), "%s/%s.key", keydir, name);
+	} else if (keyfile) {
+		snprintf(path, sizeof(path), "%s", keyfile);
+	} else {
+		return -EINVAL;
+	}
+
+	store = OSSL_STORE_open(path, NULL, NULL, NULL, NULL);
+	ERR(!store, "OSSL_STORE_open");
+
+	/*
+	 * Only look for providers who provide a private key.
+	 *
+	 * Failing to set this before OSSL_STORE_load() will make OpenSSL pass 0
+	 * as expected_type to the provider, which it should understand as
+	 * "any", but badly written providers may have forgotten to implement
+	 * that special case.
+	 * See https://docs.openssl.org/3.0/man3/OSSL_STORE_expect/#description
+	 */
+	ret = OSSL_STORE_expect(store, OSSL_STORE_INFO_PKEY);
+	ERR(!ret, "OSSL_STORE_expect");
+
+	while (!OSSL_STORE_eof(store)) {
+		OSSL_STORE_INFO *info = OSSL_STORE_load(store);
+
+		if (!info) {
+			drain_openssl_errors(__LINE__, 0);
+			continue;
+		}
+		if (OSSL_STORE_INFO_get_type(info) == OSSL_STORE_INFO_PKEY) {
+			private_key = OSSL_STORE_INFO_get1_PKEY(info);
+			ERR(!private_key, "OSSL_STORE_INFO_get1_PKEY");
+		}
+		OSSL_STORE_INFO_free(info);
+		if (private_key)
+			break;
+	}
+	OSSL_STORE_close(store);
+
+	if (!private_key)
+		return rsa_err("Failure loading private key");
+
+	*evpp = private_key;
+
+	return 0;
+#else
 	char path[1024] = {0};
 	FILE *f = NULL;
 
@@ -220,6 +565,7 @@ static int rsa_pem_get_priv_key(const char *keydir, const char *name,
 	fclose(f);
 
 	return 0;
+#endif
 }
 
 /**
@@ -309,7 +655,7 @@ static int rsa_engine_get_priv_key(const char *keydir, const char *name,
  *
  * @keydir:	Directory containing the key (PEM file) or key prefix (engine)
  * @name	Name of key
- * @engine	Engine to use for signing
+ * @engine	Engine to use or NULL when using a provider
  * @evpp	Returns EVP_PKEY object, or NULL on failure
  * Return: 0 if ok, -ve on error (in which case *evpp will be set to NULL)
  */

-- 
2.56.1

