Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB534606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 22:27:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=pogAhQAO;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YI7QYLhL
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C1C1461020;
	Thu, 17 Dec 2026 22:27:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id J2M2CRu0f6YT; Thu, 17 Dec 2026 22:27:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B772860FB1
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797546425;
	b=FXHjnbdIjh0vuQGdoiNCf5xEMgi34kHI1s7iYXf+Qk1T4wQBZzInsW201I8eYXraWgOr
	 C+4KZxVvt3S6PDk5a38+uBS457ycltS/w7QSlPQeJjMGJ9EC7E5l8nL5MieWRJSgqkp2J
	 nXsAPT6Kfk5susgkdtC4fcHZFNk9H8a69Uzxg4CjbVaPXLnTFL7JnA+c3dyG0yt4QidM2
	 ZXopDNyxJGYqEdtcDje+bwlXoSFmTXg5jmdyc524BR4xakrNE/aIYjM/sx8AhkMrTx+zt
	 IaFwLo13qpzasGdqO4v4q1hMPp5/CH46t9VPgqWKpPi9Qq3+s786UlAGOPQC4cETAmw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797546425;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=T+sXedknyU5m/ykTFmNCqNVM2kHjJOiMaDrSUyey/v8=;
	b=JP+f3F4UXWIlFx4V3HP2qE1Yx9Bq8OAMw+E6Vu4RUCD/yIN+tHNORxI7FbUl01hJNwsz
	 jEU0aZH3H3MjNbudlbHDlpuqstIWE4HWLWGcBtfGvW7C8zcnA0JRQGrxXAWsFO4ojjL5m
	 HptsJfwnbz95BCLEa9itoyVHaVIatyB2qbP+Dv9C9mm6ZokAFf2fhO9pN7i3qpd0NbS8/
	 WFrt5qm4DNJ+Tg7MAKSi8+pPITJ2QLlqRPKCYw/BnSEEMW3qBIGDrQR/hKqIkz77gUoEf
	 scNpT9AzXfWjmZkRmsahTuc1vvFLSAZ0MuuE0LxV2jFGtXOvIvdZn066Qna6nnlCOyg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797546425;
	bh=T+sXedknyU5m/ykTFmNCqNVM2kHjJOiMaDrSUyey/v8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=pogAhQAOTRBNkjcyt2vyEHWAoPeWgnBL4Rcsau6EacmaRkqmlJmxx7lN8L2BeT0lZ
	 sBOT7racyvtSxo2sPChpjAlaKVygqg99wuf5vQu7+oomEJrknwH/X+lkERNkq7Juo7
	 TPM95fU8VG4EJ0btaTuhi1h3w1pX1yZjGV21ixL77syGXY8T2/HZM4ZLYprEtrSLLi
	 CttE1r1c1ID6JHhqA+CLtzvudDQqLh+U9eaKQXylv8TMpOlLLHzO6keWHeSadkmSiK
	 blbms1XQEDCC2Deo0/mMTKOLxC7mM0aGibGQxkO1PcNr3p8LmZ21rR6U38po3N6pmI
	 9D0wk0eB8038A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B772860FB1;
	Thu, 17 Dec 2026 22:27:05 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 56E22D3
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 22:27:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 3B2E6822CE
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 22:27:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id U92MmnrfVEX7 for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 22:27:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 39BFF822C9
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::735"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::735; helo=mail-qk1-x735.google.com;
 envelope-from=raymondmaoca@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=YI7QYLhL
Received: from mail-qk1-x735.google.com (mail-qk1-x735.google.com
 [IPv6:2607:f8b0:4864:20::735])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 39BFF822C9
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 22:27:02 +0000 (UTC)
Received: by mail-qk1-x735.google.com with SMTP id
 af79cd13be357-9495c633eb5so77150885a.1
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 14:27:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797546422; x=1798151222;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=T+sXedknyU5m/ykTFmNCqNVM2kHjJOiMaDrSUyey/v8=;
 b=YI7QYLhLctki1vpSbzWaqGcVLmqFBqOxfAQHGbromWVkAU5kRwF86eSWjXn1YLnQA2
 JHtsGIILPlt3bvgeG580ZHeJKc8r4924l3g4H00i1XGDS8yBpoQgrF86sUSluI3kNOof
 RItnAtmlW/h4colYkRD9lraMhxLneuYIE224Am1Gy+Gqy7kiKeA2Xuc5yF8I26+b7tjv
 uwOepllFVPzvRMNAEb0UrVH0jOcSJlosjYWfvLf+y6cwWiGA12Mts1xYl9y7AQxK1iJE
 wxXUoi0s68q5iroIT5ZEb49A762j6gnqv3qb3WFIdls+jBn7vhbaWwl8PXX9fFqvhHk8
 n8Pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797546422; x=1798151222;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=T+sXedknyU5m/ykTFmNCqNVM2kHjJOiMaDrSUyey/v8=;
 b=ZwHazrbPsfv3kBd6rlFG/HVCPbiCRJQvdB4t+YKGjgPR2/vPLDGLL616Hg0NfcKZGy
 trOkdzqVETtRXVU5FhCkmNbF2OgWw/0VTEdaciR8XOlAVY8YjCCIRRZ7+rWgL45tj8JZ
 Yt7jQXqmPE0mjLrQiYN9ct3DSFN04Lw4eUWUlhts0LpfyDJ1CYSVba0iLkIcIU9LLkRL
 Z1ygz6SZzquGOi7HhH5Fjb+nP02bfs4ioO339iCv1AR7Ey99u83371hLlv/+0auLLQho
 oKT88Q4TsAyZQfi8cVep2aBktzDKiDGMFJ4SFkFaCApKInQiF61x1d1grIPzRIpv8xko
 sX7g==
X-Gm-Message-State: AB4q+uETFnj3136UCxMkxcgoiVIv1eYBYQxSZvwGdzhwV7ArW80bMfE8
 LhB2PI2VtQhXQbVD2ZhLTYuxL+hh25//s5jaPv6zInkaYJVy6Q7a9o30WUH5SA==
X-Gm-Gg: AZFdTZfNUfdsbogyGMzMzrbVnFMt7MVq3NZw0T+JL2NyvvvxngFIPOiYDQnKZmK90ZO
 webLmcjujclz7iQVn/ziqb3gWYlOPaZV7K6sE/4R4o+QCru0AgAKLtpwDdzl6UIsH8VoeQvqwXf
 1TxiUk++xfmos4frl2yvKhPHf29RX0UJF3Z6P98j9cu71/anYaBgGLGR/s1WhHwe0yxIAj3ku/X
 OcTWn9r/Xz6aMsKpfdO/I4/lZmxuSVxXH0dcWYoikeG10TgGzJviBdc8oxQbDKluxymQyu+SRB3
 LQD9n9GL2EdBXLW4fAh/rMuGtnPeK/YLapbeqwHe/o+yXLPtvdjXP44/o01bnt+hPw3wS3h0GZu
 sUMvueoHwGvSQzGyAKaWs7MCwAUTKMptgfbX3bc1KESAIXd4dyLU0dkH5Biz2upz7UmyGrMtPTO
 gE2ZGZCzGUIuiywfTTHLEsa3evCzfS92YBNu4Ho7GxSj4zdRWI0vJjhMZcpjTgKqOA9xhOUftm2
 leIY/H8ucOsEAOCuzaFnpDYbc3RzPx7/Sy5oYwUtu+PYqi8F0FSNFd1Ujx4J1HdF2XN20E595OP
 tORkwfMjdOzPvP07phbIkThGrVirxsb2hs6J68qUAOqgvy7RgreXLA/brTltyo+2Iueu2Q==
X-Received: by 2002:a05:620a:288b:b0:94c:b0f5:7aa8 with SMTP id
 af79cd13be357-94f11812675mr649834485a.33.1797546421838; 
 Thu, 17 Dec 2026 14:27:01 -0800 (PST)
Received: from ubuntu.localdomain ([65.95.109.35])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94d82361c3csm464831585a.39.2026.12.17.14.27.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 14:27:01 -0800 (PST)
From: Raymond Mao <raymondmaoca@gmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Raymond Mao <raymondmaoca@gmail.com>, Tom Rini <trini@konsulko.com>,
 Jerome Forissier <jerome.forissier@arm.com>,
 David Lechner <dlechner@baylibre.com>,
 James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH 22/25] net: lwip: Use PSA initialization and RNG for TLS
Date: Thu, 17 Dec 2026 17:24:19 -0500
Message-Id: <20261217222424.834621-23-raymondmaoca@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261217222424.834621-1-raymondmaoca@gmail.com>
References: <20261217222424.834621-1-raymondmaoca@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace the private entropy and CTR_DRBG contexts with the shared
PSA core and the DM RNG callback. Remove the obsolete hardware poll
hook from wget. Update the PK and ticket calls for MbedTLS 4 and
release the connection state if setting the hostname fails.

Signed-off-by: Raymond Mao <raymondmaoca@gmail.com>
---
 .../src/apps/altcp_tls/altcp_tls_mbedtls.c    | 90 +++----------------
 net/lwip/wget.c                               | 23 -----
 2 files changed, 14 insertions(+), 99 deletions(-)

diff --git a/lib/lwip/lwip/src/apps/altcp_tls/altcp_tls_mbedtls.c b/lib/lwip/lwip/src/apps/altcp_tls/altcp_tls_mbedtls.c
index e129e944f04..2f4390a56c1 100644
--- a/lib/lwip/lwip/src/apps/altcp_tls/altcp_tls_mbedtls.c
+++ b/lib/lwip/lwip/src/apps/altcp_tls/altcp_tls_mbedtls.c
@@ -70,8 +70,7 @@
 #include "altcp_tls_mbedtls_mem.h"
 
 /* @todo: which includes are really needed? */
-#include "mbedtls/entropy.h"
-#include "mbedtls/ctr_drbg.h"
+#include "psa/crypto.h"
 #include "mbedtls/x509.h"
 #include "mbedtls/ssl.h"
 #include "mbedtls/net_sockets.h"
@@ -84,15 +83,6 @@
 
 #include <string.h>
 
-#ifndef ALTCP_MBEDTLS_ENTROPY_PTR
-#define ALTCP_MBEDTLS_ENTROPY_PTR   NULL
-#endif
-#ifndef ALTCP_MBEDTLS_ENTROPY_LEN
-#define ALTCP_MBEDTLS_ENTROPY_LEN   0
-#endif
-#ifndef ALTCP_MBEDTLS_RNG_FN
-#define ALTCP_MBEDTLS_RNG_FN   mbedtls_entropy_func
-#endif
 
 /* Variable prototype, the actual declaration is at the end of this file
    since it contains pointers to static functions declared here */
@@ -118,13 +108,6 @@ struct altcp_tls_config {
 #endif
 };
 
-/** Entropy and random generator are shared by all mbedTLS configuration */
-struct altcp_tls_entropy_rng {
-  mbedtls_entropy_context entropy;
-  mbedtls_ctr_drbg_context ctr_drbg;
-  int ref;
-};
-static struct altcp_tls_entropy_rng *altcp_tls_entropy_rng;
 
 static err_t altcp_mbedtls_lower_recv(void *arg, struct altcp_pcb *inner_conn, struct pbuf *p, err_t err);
 static err_t altcp_mbedtls_setup(void *conf, struct altcp_pcb *conn, struct altcp_pcb *inner_conn);
@@ -643,13 +626,18 @@ altcp_mbedtls_setup(void *conf, struct altcp_pcb *conn, struct altcp_pcb *inner_
   if (ret != 0) {
     LWIP_DEBUGF(ALTCP_MBEDTLS_DEBUG, ("mbedtls_ssl_setup failed\n"));
     /* @todo: convert 'ret' to err_t */
+    mbedtls_ssl_free(&state->ssl_context);
     altcp_mbedtls_free(conf, state);
     return ERR_MEM;
   }
   /* tell mbedtls about our I/O functions */
   mbedtls_ssl_set_bio(&state->ssl_context, conn, altcp_mbedtls_bio_send, altcp_mbedtls_bio_recv, NULL);
 
-  mbedtls_ssl_set_hostname(&state->ssl_context, config->host);
+  if (mbedtls_ssl_set_hostname(&state->ssl_context, config->host) != 0) {
+    mbedtls_ssl_free(&state->ssl_context);
+    altcp_mbedtls_free(conf, state);
+    return ERR_VAL;
+  }
   altcp_mbedtls_setup_callbacks(conn, inner_conn);
   conn->inner_conn = inner_conn;
   conn->fns = &altcp_mbedtls_functions;
@@ -739,48 +727,6 @@ altcp_mbedtls_debug(void *ctx, int level, const char *file, int line, const char
 }
 #endif
 
-static err_t
-altcp_mbedtls_ref_entropy(void)
-{
-  LWIP_ASSERT_CORE_LOCKED();
-
-  if (!altcp_tls_entropy_rng) {
-    altcp_tls_entropy_rng = (struct altcp_tls_entropy_rng *)altcp_mbedtls_alloc_config(sizeof(struct altcp_tls_entropy_rng));
-    if (altcp_tls_entropy_rng) {
-      int ret;
-      altcp_tls_entropy_rng->ref = 1;
-      mbedtls_entropy_init(&altcp_tls_entropy_rng->entropy);
-      mbedtls_ctr_drbg_init(&altcp_tls_entropy_rng->ctr_drbg);
-      /* Seed the RNG, only once */
-      ret = mbedtls_ctr_drbg_seed(&altcp_tls_entropy_rng->ctr_drbg,
-                                  ALTCP_MBEDTLS_RNG_FN, &altcp_tls_entropy_rng->entropy,
-                                  ALTCP_MBEDTLS_ENTROPY_PTR, ALTCP_MBEDTLS_ENTROPY_LEN);
-      if (ret != 0) {
-        LWIP_DEBUGF(ALTCP_MBEDTLS_DEBUG, ("mbedtls_ctr_drbg_seed failed: %d\n", ret));
-        mbedtls_ctr_drbg_free(&altcp_tls_entropy_rng->ctr_drbg);
-        mbedtls_entropy_free(&altcp_tls_entropy_rng->entropy);
-        altcp_mbedtls_free_config(altcp_tls_entropy_rng);
-        altcp_tls_entropy_rng = NULL;
-        return ERR_ARG;
-      }
-    } else {
-      return ERR_MEM;
-    }
-  } else {
-    altcp_tls_entropy_rng->ref++;
-  }
-  return ERR_OK;
-}
-
-static void
-altcp_mbedtls_unref_entropy(void)
-{
-  LWIP_ASSERT_CORE_LOCKED();
-
-  if (altcp_tls_entropy_rng && altcp_tls_entropy_rng->ref) {
-      altcp_tls_entropy_rng->ref--;
-  }
-}
 
 /** Create new TLS configuration
  * ATTENTION: Server certificate and private key have to be added outside this function!
@@ -833,7 +779,7 @@ altcp_tls_create_config(int is_server, u8_t cert_count, u8_t pkey_count, int hav
 
   mbedtls_ssl_config_init(&conf->conf);
 
-  if (altcp_mbedtls_ref_entropy() != ERR_OK) {
+  if (psa_crypto_init() != PSA_SUCCESS) {
     altcp_mbedtls_free_config(conf);
     return NULL;
   }
@@ -843,13 +789,12 @@ altcp_tls_create_config(int is_server, u8_t cert_count, u8_t pkey_count, int hav
                                     MBEDTLS_SSL_TRANSPORT_STREAM, MBEDTLS_SSL_PRESET_DEFAULT);
   if (ret != 0) {
     LWIP_DEBUGF(ALTCP_MBEDTLS_DEBUG, ("mbedtls_ssl_config_defaults failed: %d\n", ret));
-    altcp_mbedtls_unref_entropy();
+    mbedtls_ssl_config_free(&conf->conf);
     altcp_mbedtls_free_config(conf);
     return NULL;
   }
   mbedtls_ssl_conf_authmode(&conf->conf, authmode);
 
-  mbedtls_ssl_conf_rng(&conf->conf, mbedtls_ctr_drbg_random, &altcp_tls_entropy_rng->ctr_drbg);
 #if ALTCP_MBEDTLS_LIB_DEBUG != LWIP_DBG_OFF
   mbedtls_ssl_conf_dbg(&conf->conf, altcp_mbedtls_debug, stdout);
 #endif
@@ -862,11 +807,10 @@ altcp_tls_create_config(int is_server, u8_t cert_count, u8_t pkey_count, int hav
 #if defined(MBEDTLS_SSL_SESSION_TICKETS) && ALTCP_MBEDTLS_USE_SESSION_TICKETS
   mbedtls_ssl_ticket_init(&conf->ticket_ctx);
 
-  ret = mbedtls_ssl_ticket_setup(&conf->ticket_ctx, mbedtls_ctr_drbg_random, &altcp_tls_entropy_rng->ctr_drbg,
-    ALTCP_MBEDTLS_SESSION_TICKET_CIPHER, ALTCP_MBEDTLS_SESSION_TICKET_TIMEOUT_SECONDS);
+  ret = mbedtls_ssl_ticket_setup(&conf->ticket_ctx, PSA_ALG_GCM,
+    PSA_KEY_TYPE_AES, 256, ALTCP_MBEDTLS_SESSION_TICKET_TIMEOUT_SECONDS);
   if (ret) {
     LWIP_DEBUGF(ALTCP_MBEDTLS_DEBUG, ("mbedtls_ssl_ticket_setup failed: %d\n", ret));
-    altcp_mbedtls_unref_entropy();
     altcp_mbedtls_free_config(conf);
     return NULL;
   }
@@ -918,7 +862,7 @@ err_t altcp_tls_config_server_add_privkey_cert(struct altcp_tls_config *config,
     return ERR_VAL;
   }
 
-  ret = mbedtls_pk_parse_key(pkey, (const unsigned char *) privkey, privkey_len, privkey_pass, privkey_pass_len, mbedtls_ctr_drbg_random, &altcp_tls_entropy_rng->ctr_drbg);
+  ret = mbedtls_pk_parse_key(pkey, (const unsigned char *) privkey, privkey_len, privkey_pass, privkey_pass_len);
   if (ret != 0) {
     LWIP_DEBUGF(ALTCP_MBEDTLS_DEBUG, ("mbedtls_pk_parse_public_key failed: %d\n", ret));
     mbedtls_x509_crt_free(srvcert);
@@ -1023,7 +967,7 @@ altcp_tls_create_config_client_2wayauth(const u8_t *ca, size_t ca_len, const u8_
   }
 
   mbedtls_pk_init(conf->pkey);
-  ret = mbedtls_pk_parse_key(conf->pkey, privkey, privkey_len, privkey_pass, privkey_pass_len, mbedtls_ctr_drbg_random, &altcp_tls_entropy_rng->ctr_drbg);
+  ret = mbedtls_pk_parse_key(conf->pkey, privkey, privkey_len, privkey_pass, privkey_pass_len);
   if (ret != 0) {
     LWIP_DEBUGF(ALTCP_MBEDTLS_DEBUG, ("mbedtls_pk_parse_key failed: %d 0x%x\n", ret, -1*ret));
     altcp_tls_free_config(conf);
@@ -1069,7 +1013,6 @@ altcp_tls_free_config(struct altcp_tls_config *conf)
   }
   mbedtls_ssl_config_free(&conf->conf);
   altcp_mbedtls_free_config(conf);
-  altcp_mbedtls_unref_entropy();
 }
 
 void
@@ -1077,12 +1020,7 @@ altcp_tls_free_entropy(void)
 {
   LWIP_ASSERT_CORE_LOCKED();
 
-  if (altcp_tls_entropy_rng && altcp_tls_entropy_rng->ref == 0) {
-    mbedtls_ctr_drbg_free(&altcp_tls_entropy_rng->ctr_drbg);
-    mbedtls_entropy_free(&altcp_tls_entropy_rng->entropy);
-    altcp_mbedtls_free_config(altcp_tls_entropy_rng);
-    altcp_tls_entropy_rng = NULL;
-  }
+  /* The PSA core owns the RNG and is shared with other U-Boot users. */
 }
 
 /* "virtual" functions */
diff --git a/net/lwip/wget.c b/net/lwip/wget.c
index 96ee600c5e1..ad60a140542 100644
--- a/net/lwip/wget.c
+++ b/net/lwip/wget.c
@@ -11,7 +11,6 @@
 #include "lwip/altcp_tls.h"
 #include <lwip/errno.h>
 #include <lwip/timeouts.h>
-#include <rng.h>
 #include <mapmem.h>
 #include <net.h>
 #include <time.h>
@@ -61,28 +60,6 @@ static void wget_lwip_set_file_size(u32_t rx_content_len)
 
 bool wget_validate_uri(char *uri);
 
-int mbedtls_hardware_poll(void *data, unsigned char *output, size_t len,
-			  size_t *olen)
-{
-	struct udevice *dev;
-	int ret;
-
-	*olen = 0;
-
-	ret = uclass_get_device(UCLASS_RNG, 0, &dev);
-	if (ret) {
-		log_err("Failed to get an rng: %d\n", ret);
-		return ret;
-	}
-	ret = dm_rng_read(dev, output, len);
-	if (ret)
-		return ret;
-
-	*olen = len;
-
-	return 0;
-}
-
 static int parse_url(char *url, char *host, u16 *port, char **path,
 		     bool *is_https)
 {
-- 
2.25.1

