Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D570B606A322
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 17:20:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ud71gRmQ;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=GKji4lm2
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id AC6B6867BD;
	Thu,  3 Dec 2026 17:20:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YlmxSQ6TLgYA; Thu,  3 Dec 2026 17:20:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2D46686714
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796318404;
	b=gELgtN6ej5WxaxMR7NXRwVIVsn7kEM0OVcWVQhZXC25ILZ3LfbrDLy384tuxeKJEVBTE
	 RJUOmDqzbUoAJBB8sCQg4BgjgDpId/U0ThAymHal7y423uFd8zW+ogeAENh2hSAGjBJPM
	 Qe1Cnq1TRyehEHv1/hzSnHu2U066KYw4XfCtnxLi7BeOxLs/5xmqZ46e8wBeh5fj0YQyL
	 4NYkfm2L8yrUyv8h3+EgUQUD1TO21ES8pDDQG8+2QFM4lmHTJ569eJ/HXZO5pp0v2fC59
	 Q9TK633rBWXx9xI+jdfCXkAxJdLWwi5iKECI5yC7YB51c3trzIuYuZiBOFkGXrtcBlw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796318404;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=vDnguspXgjQoWmzwMsJdDsIiT64qGM9PQ693cPkG3N8=;
	b=d7ZXmQsJg1D2wyLL20f/ZW75h6QXGanS+2zjrRM/SM3VR0qlKZ4/d/VcNNECX9CtlJzT
	 B/j2dRduwZaww13EfT/yG5+gQXOVqnHWcwftiThKiboThGo1AtjWrq7y+ELrP0eA+6iHS
	 aibb5nFUpEssC2mtUJIw/E9vKJMJ814GixeH2KeKCBSeW9pmAaqDIv4fsy+gGKAFjqLMQ
	 tUOC4tzCIRSpyKodqQEn7hcuefr1LmKXvSODzYfA9v5PHqBAdPwskfZWyT2iTJtDuPCx2
	 MqabUaV3yZej81/BQ/BeJOnt9xSWsXnZlNtyKS6aR/RjuSLIlUN4y9pZEQqQo+Zugug==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796318404;
	bh=vDnguspXgjQoWmzwMsJdDsIiT64qGM9PQ693cPkG3N8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ud71gRmQq+k4J0rRqO186NzOkFQWKmon/TK9SZE7Wu0nYyaSf7lC7YZtpdQ8bSN4W
	 N3KyEUMJePGQ4DLvI2ikoDKisJakp9bb7sfPdVI9yA6HKcikr+Rl/qy0fgFkDikAZB
	 d899SlXRbtlJlvd/O5UrUxiNDp99Gte+0YbcZIQT+ZRXdOlxf1FafTCrbauELPhOIj
	 ihI+I6T8rAUbyQxKp13KZqL++allpD2e6rbsT3k1d7JI7Qjyt1oMkUU2tId3X4GMIZ
	 BDwcwaRHNh5COjOigakH3colw4lDK9bvFDwgvPjHjths1y6DG79xC+vIoPHWrL/Tw3
	 psfhOKq+SotYQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2D46686714;
	Thu,  3 Dec 2026 17:20:04 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id AFE1C2C7
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:19:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id ADD1640597
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:19:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZBblsC4SpAGL for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 17:19:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org BDC7040486
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42a; helo=mail-wr1-x42a.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=GKji4lm2
Received: from mail-wr1-x42a.google.com (mail-wr1-x42a.google.com
 [IPv6:2a00:1450:4864:20::42a])
 by smtp4.osuosl.org (Postfix) with ESMTPS id BDC7040486
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:19:36 +0000 (UTC)
Received: by mail-wr1-x42a.google.com with SMTP id
 ffacd0b85a97d-4c3f0acc1easo38296f8f.0
 for <u-boot@lists.u-boot-project.org>; Thu, 03 Dec 2026 09:19:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1796318375; x=1796923175;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vDnguspXgjQoWmzwMsJdDsIiT64qGM9PQ693cPkG3N8=;
 b=GKji4lm2v5Lh/jZWFaQJ0phWYzJ8AptteDrvz0LAvnjEtJK5bAxQyUmP3qZ4QXASP3
 GP1oP5H8FmD75kBHWIV6gFgqJQsZPyZd5DzGDhqn/L+kC6lwhZDzth4DITQL+EA84E31
 ix/hR2lFSKmxILkU/tsM6k7yf2LzE2/iYAqMY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796318375; x=1796923175;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=vDnguspXgjQoWmzwMsJdDsIiT64qGM9PQ693cPkG3N8=;
 b=KZW0DU5dBe6eP1MQh82UgB9OqexH3OslLfovLNjKjY6WjLYsjNNyf04Awq7GSdul4N
 25YCvqF5XrwRUGrMJK3icoI16UKY9Vo9VTXGc6w9wiryYNqzmwc8BeNyQ1bAETWImksN
 VnHK1c2OTQXlW6uKG47/hhly1Ks95XiHRj0R2hCZ+8v8JRzgk8ynKQQE1MlhCX9imayC
 XQSh04SL0RT8fEVR9NqMKrG0IBX6H/JMGwoc7aAoFD00jDDxwdE7T+kP95nzowDciGVB
 aUGF96aW1RwwwPrjVLhLwl5Cl1lLRwABICRmdnri5JIx8AEjRMErF7g0xcrZTvMOt7Jn
 tmUA==
X-Forwarded-Encrypted: i=1;
 AL+hErHsAKqk5S9b5Za088ooOKdNkHWNwAiMd19I4jnbsVvDnSlG3Eh9qo9WMeX8pYdCGYuR1oFwWNI=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z/7HDee7i+wq/RiVhjaoWTSDLOACcMy7wgsEeWFIa0TL7GGR/ru
 W9900l6Ed1srGde/9zRiNYABDyDEyxbbQGgh6fP6fDoMIg7cAfllzQ9NK4QIxmm5ENs=
X-Gm-Gg: AZFdTZfq+ROXGlgK5pvokvrgbDWDNyydQhU9UEkBM+03mH6+MJJnyb1OdaghjJWnBQg
 4Yh5W2B5yQRFRBVRIMuNCB4V1LMvte4cSG2htXfUmD6BABcZXnAhoc21XRxPhRjpWveJXGZlA1Z
 UYDrpngdZJT3uqPAtIu1oeBFwf3jJQdtvLMY1VZXh4qg4XLw42AnYyyPfksDbdiGl95kgAeXajT
 MAhfTkNB06Lwcf4odpSeJcqs8XvmFMNuUFI+tkMZQVGDbPZce1+zUQBwVVeWshQRZVo5+PyVExr
 zUoW6W+1LiiAA2DCqNPlIVot1PnusrZrvD3MAtvZjx4MQiJSnrzNG5wVBtSEuSUfT/NJZSut2hu
 9yb86G22LF0EnanA/lgPscyzgGhEeTmyjmhMD6t7YxrGcTookDT6iojqApl5IFESlrruKYT/P8b
 cLhDO7569caJQrTo+ew5t/TB9me7H7t85VfuT2hX1p5BQJ0M3Fuprkq/sacVPL0eTvedOlche5F
 oIv6/Wkzyg9QCzLy1sQE5OvkrkR/HSgmuqxjlLreKwB1Asv4x5lLfMc9IIpqk+YAhEXhtpIAc9w
 Zpcp+TKtOlpQSzCYIZxwZ1Mfcw1AocbAOxSUMQhgwzMuEI8C0SJDYvdwsGQQjduEfonWa78n7lx
 Z/Ta8zsWSkhc5VzxGsRJepGOrgAt2nRfn7SBVQ7Jk8HEb+TpjRz/FoLLxXIP/kSIw0m3npkuL2a
 vDN68/obKEVhQ/rwxJXaAbCimnDQ==
X-Received: by 2002:a05:6000:2909:b0:492:2b36:a149 with SMTP id
 ffacd0b85a97d-4cf4bb393b1mr6002839f8f.25.1796318374973; 
 Thu, 03 Dec 2026 09:19:34 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-79-14-29-58.business.telecomitalia.it. [79.14.29.58])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d173ab8e3fsm329012f8f.42.2026.12.03.09.19.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 09:19:34 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Patrice Chotard <patrice.chotard@foss.st.com>,
 Patrick Delaunay <patrick.delaunay@foss.st.com>
Cc: michael@amarulasolutions.com, Yannick Fertre <yannick.fertre@foss.st.com>,
 linux-amarula@amarulasolutions.com,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Tom Rini <trini@konsulko.com>, u-boot@lists.u-boot-project.org (open list)
Subject: [PATCH v4 21/29] configs: stm32mp25: move FWU A/B boot environment to
 common settings
Date: Thu,  3 Dec 2026 18:18:06 +0100
Message-ID: <20261203171852.62649-22-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203171852.62649-1-dario.binacchi@amarulasolutions.com>
References: <20261203171852.62649-1-dario.binacchi@amarulasolutions.com>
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The distro boot environment booting from the bootfs partition of the
bank selected by the TF-A only depends on the FWU multi-bank support, so
it is not specific to the STMicroelectronics boards.

Move it to the STM32MP25 common settings, so that other vendor boards
can use it too.

No functional change intended.

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Reviewed-by: Patrice Chotard <patrice.chotard@foss.st.com>

---

(no changes since v3)

Changes in v3:
- Add Reviewed-by tag

 include/configs/stm32mp25_common.h    | 20 ++++++++++++++++++++
 include/configs/stm32mp25_st_common.h | 15 ---------------
 2 files changed, 20 insertions(+), 15 deletions(-)

diff --git a/include/configs/stm32mp25_common.h b/include/configs/stm32mp25_common.h
index a334b47b555b..7eb5c4ffc00f 100644
--- a/include/configs/stm32mp25_common.h
+++ b/include/configs/stm32mp25_common.h
@@ -86,6 +86,25 @@
 #define STM32MP_BOARD_EXTRA_ENV
 #endif
 
+/*
+ * With FWU multi-bank update, boot from the bootfs partition of the bank
+ * selected by the TF-A ("boot_partuuid" set from the FWU metadata),
+ * falling back to the bootable partitions if it is not available.
+ */
+#ifdef CONFIG_FWU_MULTI_BANK_UPDATE
+#define SCAN_DEV_FOR_BOOT_PARTS \
+	"setenv devplist; " \
+	"env exists boot_partuuid && " \
+		"part number ${devtype} ${devnum} ${boot_partuuid} devplist; " \
+	"env exists devplist || " \
+		"part list ${devtype} ${devnum} -bootable devplist; "
+
+#define STM32MP_FWU_ENV \
+	"altbootcmd=${bootcmd}\0"
+#else
+#define STM32MP_FWU_ENV
+#endif
+
 #define STM32MP_EXTRA \
 	"env_check=if env info -p -d -q; then env save; fi\0" \
 	"boot_net_usb_start=true\0"
@@ -119,6 +138,7 @@
 	STM32MP_BOOTCMD \
 	BOOTENV \
 	STM32MP_EXTRA \
+	STM32MP_FWU_ENV \
 	STM32MP_BOARD_EXTRA_ENV
 
 #endif
diff --git a/include/configs/stm32mp25_st_common.h b/include/configs/stm32mp25_st_common.h
index 0b0267ae99b0..cb679eb1be22 100644
--- a/include/configs/stm32mp25_st_common.h
+++ b/include/configs/stm32mp25_st_common.h
@@ -8,22 +8,7 @@
 #ifndef __CONFIG_STM32MP25_ST_COMMON_H__
 #define __CONFIG_STM32MP25_ST_COMMON_H__
 
-#ifdef CONFIG_FWU_MULTI_BANK_UPDATE
-#define SCAN_DEV_FOR_BOOT_PARTS \
-	"setenv devplist; " \
-	"env exists boot_partuuid && " \
-		"part number ${devtype} ${devnum} ${boot_partuuid} devplist; " \
-	"env exists devplist || " \
-		"part list ${devtype} ${devnum} -bootable devplist; "
-
-#define ST_STM32MP25_FWU_ENV \
-	"altbootcmd=${bootcmd}\0"
-#else
-#define ST_STM32MP25_FWU_ENV
-#endif
-
 #define STM32MP_BOARD_EXTRA_ENV \
-	ST_STM32MP25_FWU_ENV \
 	"usb_pgood_delay=2000\0" \
 	"console=ttySTM0\0"
 
-- 
2.43.0

