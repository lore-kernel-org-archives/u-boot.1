Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77C2B606A31F
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 21:26:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=E5ev75NI;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=CarbnScM
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9E3FC4059B;
	Tue, 29 Dec 2026 21:26:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KuOHxia27Qec; Tue, 29 Dec 2026 21:26:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org EF8DC405AA
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798579604;
	b=MGUYfyN4CGhuD3yHheYP7O1TGFgNf8HnKyckaDnRUzr+yC2Rj2KOvxKjJ5T6CkB4KpwQ
	 d3+lXuXCDMPgUiq4BcsHojwra5res7OUTnBFcgrp8qLB/SklYgmF61dS0FoCv5ATSCJBg
	 Uz6+JkTiOLMCvZJCQfraVGrbOlxSGhACvesNiCgbRj+J3wGEQW81sJr/Qk/QKoJj/UkKc
	 sgP8kYC6f5tMmpqUFmLzvifq/o3CfCpQs1Dnr/VE7F0egHLwMFa/7kyKBlQZueeZpRv2P
	 GW7zgTOUAaICSkLnVxSXuen3MKCZAcUvHtbqNaLEe9vyZupyXidvb1N3FaEVhRTzqyg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798579604;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=6RI3FD2BNaek2ZuPw2Kctrp/m7K3o+/oITFC2gtkUpI=;
	b=nKx4DbRLRcT4Gx9MydPtXCCmRwGaGb584xUNmBuPQXRLvKx8GyNBjaJa6jGnLZmtuK5O
	 AnVzzTJ5CZuSaUvPfzEFQCI2GEp3k8pVN/icMQvBSYRdDfZlvkHUl8vQ9VJAcC3YjEeeE
	 G9Lxm1ewF5DIlN8AxLOFQNuDC0eUOxnWNOtsoKamz64DlBxWnE7aYpvc5Ni59mo168i+h
	 +S9V5iir3v4hjKDvsoTZwHfKVxKt7tsWiyxvmyzOyiBNEeVNPhZVtaq+0QnbQZ6sFeEDs
	 GSn+Fykhd75/cfVrYRaLGhExsAm19niuKAlmpoC2sRzKKzJGgPaT0xj9d6Gm9lIH2eg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798579604;
	bh=6RI3FD2BNaek2ZuPw2Kctrp/m7K3o+/oITFC2gtkUpI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=E5ev75NIk25pb0sxCZK7ynuW3jF0a3i/L8F/pKgTd1gDhz9Hj+89lqLDATIWDBfEd
	 YStHCmKQYo6mCjZXqaAIHNKIHcL5hleKft9GwRnWGom57XbT+PP8HzzFsVqPGhHZVB
	 Db1fIKI9JqccSRNIKFvSBAV5vqPhP4gvYgkumrunFz4KOL2t364p/QlDxQO9Q/Uj98
	 Y1VNYC2dvoCtoUUwdbMOHZXoQGg4T8io3O3PN2wmL/O4S2OhHim2IS0+q11vzGZk0s
	 bchfkK8r/K7b4lbRHT8XQ5JvOFk3e5fW6otAOCC+ZosjtRvdY55gMKGNhq54trV+nQ
	 QmBsHHa+64YgQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id EF8DC405AA;
	Tue, 29 Dec 2026 21:26:43 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id B0C0E43
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 21:26:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id A22B340127
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 21:26:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FVJREFQihI4Q for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 21:26:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 9BE61401D4
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::434"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::434; helo=mail-wr1-x434.google.com;
 envelope-from=clegoffic@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=CarbnScM
Received: from mail-wr1-x434.google.com (mail-wr1-x434.google.com
 [IPv6:2a00:1450:4864:20::434])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 9BE61401D4
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 21:26:33 +0000 (UTC)
Received: by mail-wr1-x434.google.com with SMTP id
 ffacd0b85a97d-4efc3dab70bso3617556f8f.3
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 13:26:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1798579592; x=1799184392;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=6RI3FD2BNaek2ZuPw2Kctrp/m7K3o+/oITFC2gtkUpI=;
 b=CarbnScMW7FNk7WsHdqGJgOkQO3fboiZAIerVGho84S+8GgvrHXtER/yKC/F/jKvIe
 H7SAbi3RBiyVyPF0kTiql8rD3LdHaiuCjFoSfG0Fr/7HnTr7AH0tTMR/psvE+IVz3sE/
 hELaGK7lzxnVEPpEnT7VPNj2kd3lb56d6YFGr2nE3imBWdPk5LvSFL8KnmwFZcggKv1z
 Ph2mdoVEoTNlsKWWmQoXLvnuiakCFi1GaM7094z7yVd6lAI8yuPUNkMxDXXqRre/L9eT
 ncO3nz5zEk8MmZli+S+3+bgHJybIu+YchIIa1mAdT0xttVb7T3mgQcEgXD1yb/P8AEbR
 Ar3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798579592; x=1799184392;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=6RI3FD2BNaek2ZuPw2Kctrp/m7K3o+/oITFC2gtkUpI=;
 b=sA9PeLPSczN6HZtW5rowf2EA8sMBiGDlgNBKBF3oveBtH0jqrlnhJRf2vMBxcJ9cmz
 kpA9YXyE3ykv2vqkgMAdxwrmSYBrEIGQvd4e5MYti0BYCRJzsX68dIoObc/UqFIxw6Do
 C2QGO6qSgCK1AVTL715c9ieGnLjQwWb6PVzLx6J/y81jFeuY0zn23tKk+TNKA6JWDFN0
 ara9v2hzta3/C9z1aELb2xWdBplGdh75CaFS4EatoNp2EizGyuSKv2ynzLzJhbzk8cu5
 F8vYtxDt4dsMWhDQGpSXNyrX2K8tAC73gqcuhbHRbN11wtt7psfubfh1rSS1YxBxGi8m
 lfxw==
X-Gm-Message-State: AB4q+uFIQhw56iZQOjIBoP0TiGT4Z7B0Qkz5CY0GRMpkOqf9ss1R48pp
 pBgpwj6t+EbXBL4HcQYC+vZyVzpQxwA42HMaXuKIYvJqCnG46Yt45uKTujhXLvxeN3Y=
X-Gm-Gg: AZFdTZcmDUl1ss+hHx++CQ6lZ6NFfnvRQYWFZjWupLqPf4MmAdfeDGhE5w/fzUHTqjw
 VE0claGyMumhknLdDmp1Ua01K8JrdUhIbyeooqfOJqv3AwuywnQ+5Ig4zCNidxmAPMMCdVSzcNV
 Y2yDGP/IipA3TffbdN4D/xQ1YplcXC8rbp+tN4Z1LCbLjdt8ahpiYAH4SJFuLLQZl8QVNDxN1/Z
 dosWQrTgSB0Yy+iZLT7mfWVgihmoa1sBFrgT4Bbv4yXzPhbvMC2LbpspUZTUCZLTYQ0CP33GGcC
 aNDDU079HH1umdYEfe+WkEw3BtDBR1MK5GXURwWHVg5+MmvEpHkM5ngfgY6xxeSH8xLPr9uc8cF
 iAJsXtaoM1A/kqz/IONpkW71tMNnQabY3qJd/P2iXuxlloGEE75zBt5DFFG2X9w6bOv2qMop6hb
 9uxzf51sK//WR4fPNHgdJLPgkJVoe+yp9HJXSq0psUnjUqd81O4tdPEpn9J16mboRpTToXy+n1l
 EeHh6qgFCaQK3xFDhP1q1zXQwt59Zv1LSQy0bJqqhBaa4uNbz0i3VzKe4B+nQXAmbisGQCW+3Wz
 stIfwBfj57icuYUm2SZFf9+RKDBO10FYN+3Mi55cL8lgMFVoAIC6xku9oM9/laEu0mtmHxJ0v3Z
 Lp4FXmdBj7dKnqCPe+pIjA7v4qH6uYhBRCrzsxsk=
X-Received: by 2002:a05:600c:e41a:b0:4bd:46dd:e650 with SMTP id
 5b1f17b1804b1-4bdcf85bdcdmr315833825e9.1.1798579591685; 
 Tue, 29 Dec 2026 13:26:31 -0800 (PST)
Received: from localhost (2a02-842a-9b20-0d01-a06b-e180-2ea9-f6eb.rev.sfr.net.
 [2a02:842a:9b20:d01:a06b:e180:2ea9:f6eb])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae4f74adsm798054035e9.14.2026.12.29.13.26.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 13:26:31 -0800 (PST)
From: =?utf-8?q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>
Date: Tue, 29 Dec 2026 22:26:27 +0100
Subject: [PATCH v5 05/14] env: flash: Return an error when saving fails
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261229-clegoffic-env-flash-erase-v5-5-e055d9382a80@baylibre.com>
References: <20261229-clegoffic-env-flash-erase-v5-0-e055d9382a80@baylibre.com>
In-Reply-To: <20261229-clegoffic-env-flash-erase-v5-0-e055d9382a80@baylibre.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, 
 =?utf-8?q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>, 
 Marek Vasut <marek.vasut+renesas@mailbox.org>, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Jerome Forissier <jerome.forissier@arm.com>, 
 Bradley Morgan <bradley.morgan@linux.dev>, 
 Weijie Gao <weijie.gao@mediatek.com>, Fiona Klute <fiona.klute@gmx.de>
X-Mailer: b4 0.17-dev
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

env_flash_save() returns success when the sector erase or the write of the
rest of the sector fails, and with a redundant environment also when the
malloc fails.

Return an error in all these cases.

Signed-off-by: Clément Le Goffic <clegoffic@baylibre.com>
---
 env/flash.c | 37 +++++++++++++++++++++++--------------
 1 file changed, 23 insertions(+), 14 deletions(-)

diff --git a/env/flash.c b/env/flash.c
index 895aa9c24d33..a376476a45ac 100644
--- a/env/flash.c
+++ b/env/flash.c
@@ -124,19 +124,21 @@ static int env_flash_save(void)
 	env_t	env_new;
 	char	*saved_data = NULL;
 	char	flag = ENV_REDUND_OBSOLETE, new_flag = ENV_REDUND_ACTIVE;
-	int	rc = 1;
+	int	rc;
 #if CONFIG_ENV_SECT_SIZE > CONFIG_ENV_SIZE
 	ulong	up_data = 0;
 #endif
 
 	debug("Protect off %08lX ... %08lX\n", old_addr, old_end);
 
-	if (flash_sect_protect(0, old_addr, old_end))
+	rc = flash_sect_protect(0, old_addr, old_end);
+	if (rc)
 		goto done;
 
 	debug("Protect off %08lX ... %08lX\n", addr, end);
 
-	if (flash_sect_protect(0, addr, end))
+	rc = flash_sect_protect(0, addr, end);
+	if (rc)
 		goto done;
 
 	rc = env_export(&env_new);
@@ -152,6 +154,7 @@ static int env_flash_save(void)
 		if (saved_data == NULL) {
 			printf("Unable to save the rest of sector (%ld)\n",
 				up_data);
+			rc = -ENOMEM;
 			goto done;
 		}
 		memcpy(saved_data,
@@ -165,7 +168,8 @@ static int env_flash_save(void)
 	puts("Erasing Flash...");
 	debug(" %08lX ... %08lX ...", addr, end);
 
-	if (flash_sect_erase(addr, end))
+	rc = flash_sect_erase(addr, end);
+	if (rc)
 		goto done;
 
 	puts("Writing to Flash... ");
@@ -185,9 +189,10 @@ static int env_flash_save(void)
 	if (up_data) { /* restore the rest of sector */
 		debug("Restoring the rest of data to 0x%lX len 0x%lX\n",
 			addr + CONFIG_ENV_SIZE, up_data);
-		if (flash_write(saved_data,
-				addr + CONFIG_ENV_SIZE,
-				up_data))
+		rc = flash_write(saved_data,
+				 addr + CONFIG_ENV_SIZE,
+				 up_data);
+		if (rc)
 			goto perror;
 	}
 #endif
@@ -282,7 +287,7 @@ static int env_flash_save(void)
 	ulong	addr = CONFIG_ENV_ADDR;
 	ulong	end = addr + CONFIG_ENV_SECT_SIZE - 1;
 	env_t	env_new;
-	int	rc = 1;
+	int	rc;
 	char	*saved_data = NULL;
 #if CONFIG_ENV_SECT_SIZE > CONFIG_ENV_SIZE
 	ulong	up_data = 0;
@@ -294,6 +299,7 @@ static int env_flash_save(void)
 		if (saved_data == NULL) {
 			printf("Unable to save the rest of sector (%ld)\n",
 				up_data);
+			rc = -ENOMEM;
 			goto done;
 		}
 		memcpy(saved_data,
@@ -307,7 +313,8 @@ static int env_flash_save(void)
 
 	debug("Protect off %08lX ... %08lX\n", addr, end);
 
-	if (flash_sect_protect(0, addr, end))
+	rc = flash_sect_protect(0, addr, end);
+	if (rc)
 		goto done;
 
 	rc = env_export(&env_new);
@@ -315,21 +322,23 @@ static int env_flash_save(void)
 		goto done;
 
 	puts("Erasing Flash...");
-	if (flash_sect_erase(addr, end))
+	rc = flash_sect_erase(addr, end);
+	if (rc)
 		goto done;
 
 	puts("Writing to Flash... ");
 	rc = flash_write((char *)&env_new, addr, CONFIG_ENV_SIZE);
-	if (rc != 0)
+	if (rc)
 		goto perror;
 
 #if CONFIG_ENV_SECT_SIZE > CONFIG_ENV_SIZE
 	if (up_data) {	/* restore the rest of sector */
 		debug("Restoring the rest of data to 0x%lx len 0x%lx\n",
 			addr + CONFIG_ENV_SIZE, up_data);
-		if (flash_write(saved_data,
-				addr + CONFIG_ENV_SIZE,
-				up_data))
+		rc = flash_write(saved_data,
+				 addr + CONFIG_ENV_SIZE,
+				 up_data);
+		if (rc)
 			goto perror;
 	}
 #endif

-- 
2.56.1

