Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49C3C606A322
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 14:04:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=EwXXwGDo;
	dkim=pass (2048-bit key) header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256 header.s=20231125 header.b=Zfvl4ppl
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2639F61B83;
	Thu,  3 Dec 2026 14:04:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uJ8wv0nlU1wr; Thu,  3 Dec 2026 14:04:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7FC6B61B9F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796306675;
	b=JJophJyg4fATxjNtrj90oQoZAe7d/VS3L5n5dyClATMKKi4yPz8QkZHpn8+IbZqdkHKI
	 ezfIT/EOOHEoXLihkP0ck/Ol/E+3OZIYEfAAOYGTvbqGZJA9ahVTKPxec3CYRusnGgtwI
	 s/y1Cpfd+1fqKIwDuHRMsM6kloO6Xly55jWSaxVmLQJzTbNA42UcNY/7Qb0ReIP5P8alH
	 3bs/auUng6r3+xfujiyQ20Z9xMbzZN+GWezOcodfguwfjD+Ot+ZU+LOFxIBPvmNpFkF9q
	 bBQRyQ/TfdOLsZlj/U5s/dDwlImYWRT7GMgmab6T5ygl2XlKypt85Xp1FiBW5Us4esA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796306675;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Infomaniak-Routing:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=340P0fry5Eklm4dzDs0cHdGKKmjs0vV/iGPxkhndoWs=;
	b=l5X0rDPZqAll4ips2/Nk5MVQTWr4v5VxEv+LcmgTCPV1HfjpOq+xyhq+Q0IU3JNLQBkr
	 89hbg/e10QhkiLfMKePqGEKjknEF67lblzA+yi8wz8Oyf3FJIlvbeqmZp4tji5MvIqONF
	 lhTXIghE51CiJL3xYF7m3R763YRYVGfaCmEx4fyjecqkopCOTW90/skfiOKaK4OE1lOJC
	 4VvVnnTeWsi//x//se2DzoHEn16Tco6HDs3jNuG6GFGOifMgxvyvXxVPChQ8iFV+eEDQD
	 6YI3qwhrU00VMpwYOBamv7+BL4Nnl7/SxNJO/eBiWPDcIXAsttostcRIBmcdDoa8YYg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796306675;
	bh=340P0fry5Eklm4dzDs0cHdGKKmjs0vV/iGPxkhndoWs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=EwXXwGDoH0UmAK96ZoC+uLlwzn6CY3Vy868GwXZEP++sWu/PkY2UY8HOpCAaNSSUp
	 axm/cYvKX4tPxrODHKCs0LgJ/EY8MBTz5of/hjKG/QQCpzLT3nMgTAjr2z4LGDp7fE
	 I9kP2Yg3QMhDs87b8xSV1qJZU9FJV3tI/Os1Qbop7ZTzBIw47YJhC1WU4IJYBZiQ59
	 ChVRQPkwx18xZm4VXOgY0KgeUvl5T9DTf+IMeOJJiZ0/mbkr0m8lhMIga3UBqztLQe
	 arGqmka90hRpjXewfqNfwACbm3GbNYg27gF8HBgejHT3wlX6ZtcwQTHUJbYgqY+gjK
	 ixbbBL5nu2P8Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7FC6B61B9F;
	Thu,  3 Dec 2026 14:04:35 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 344F9109
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 14:04:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 19D9B40A45
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 14:04:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MEXq3UC6YVy7 for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 14:04:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 5C944400A9
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=84.16.66.171
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=84.16.66.171;
 helo=smtp-42ab.mail.infomaniak.ch; envelope-from=foss+uboot@0leil.net;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=0leil.net
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256
 header.s=20231125 header.b=Zfvl4ppl
Received: from smtp-42ab.mail.infomaniak.ch (smtp-42ab.mail.infomaniak.ch
 [84.16.66.171])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 5C944400A9
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 14:04:22 +0000 (UTC)
Received: from smtp-4-0001.mail.infomaniak.ch (smtp-4-0001.mail.infomaniak.ch
 [10.7.10.108])
 by smtp-4-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jgGZr70ZRz18r2;
 Thu,  3 Dec 2026 15:04:20 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=0leil.net;
 s=20231125; t=1796306660;
 bh=340P0fry5Eklm4dzDs0cHdGKKmjs0vV/iGPxkhndoWs=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
 b=Zfvl4pplCcdic2jCZC/Z1AXmWHx2dfP9/yXXMMrP8QDlNtfAiiUqA5xcXTNlKwnuI
 3mN2s8NN7a6/eCMkC3xI1dsGNvtoubU2tW+ucx8AD0tOUvChI7MbGKvWN+yvEhZa0A
 9GPkEPS2HqONKmFJEIODuHS2zULg6WcbNR+6jR8VQ93ZJGOL61X5xjoit8RvGXzpJo
 zmnp0+JcKy/WqR+ZivyKb/FRzhwt0CphmhwqKK1eRNmB5WsHHeElWPnV5hS0YAgQb1
 BGHqDVF0FmDIm0NcL4roVH6jfhOsKKgRxiTEyit2PUblnLKgrEIbFOZ3HIOtqg1Z4Z
 8pPG8gf6v6oNg==
Received: from unknown by smtp-4-0001.mail.infomaniak.ch (Postfix) with ESMTPA
 id 4jgGZq4d6LzbWH; Thu,  3 Dec 2026 15:04:19 +0100 (CET)
From: Quentin Schulz <foss+uboot@0leil.net>
Date: Thu, 03 Dec 2026 15:03:48 +0100
Subject: [PATCH 10/10] binman: test: do not link OpenSSL engine with libssl
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-binman-test-misc-v1-10-eb7dcb980c12@cherry.de>
References: <20261203-binman-test-misc-v1-0-eb7dcb980c12@cherry.de>
In-Reply-To: <20261203-binman-test-misc-v1-0-eb7dcb980c12@cherry.de>
To: u-boot@lists.u-boot-project.org, 
 Stefan Herbrechtsmeier <stefan.herbrechtsmeier@weidmueller.com>
Cc: David Lechner <dlechner@baylibre.com>, 
 Alper Nebi Yasak <alpernebiyasak@gmail.com>, Tom Rini <trini@konsulko.com>, 
 =?utf-8?q?J=C3=A9r=C3=A9mie_Dautheribes_=28Schneider_Electric=29?=
 <jeremie.dautheribes@bootlin.com>, 
 =?utf-8?q?Konrad_Vit=C3=A9?= <konrad.vite@cherry.de>, 
 Aristo Chen <aristo.chen@canonical.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Konrad Vité <konrad.vite@cherry.de>

The engine does not use libssl, so do not link it.

Signed-off-by: Konrad Vité <konrad.vite@cherry.de>
[rebased after the openssl-engine-supported check commit]
Signed-off-by: Quentin Schulz <quentin.schulz@cherry.de>
---
 tools/binman/test/Makefile | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/tools/binman/test/Makefile b/tools/binman/test/Makefile
index 81a303ad2434..52e50e3a633f 100644
--- a/tools/binman/test/Makefile
+++ b/tools/binman/test/Makefile
@@ -93,10 +93,10 @@ openssl-engine-supported: $(SRC)openssl-engine-supported.c
 	$(CC) -fPIC -o $@ $<
 
 dummy-rsa-engine.so: $(SRC)fit/dummy-rsa-engine.c openssl-engine-supported
-	if ./openssl-engine-supported; then			\
-		$(CC) -fPIC -shared -lcrypto -lssl -o $@ $<;	\
-	else							\
-		touch $@;					\
+	if ./openssl-engine-supported; then		\
+		$(CC) -fPIC -shared -lcrypto -o $@ $<;	\
+	else						\
+		touch $@;				\
 	fi
 
 clean:

-- 
2.56.1

