Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 233DF606A329
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 11:14:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=uVnEVlSd;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OEPqYkhr
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id F215540BDB;
	Thu, 10 Dec 2026 11:14:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oVaV8x9Yy985; Thu, 10 Dec 2026 11:14:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 719A440C36
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796901265;
	b=fsvhGxGuwn8zAsEm1CF/Nl8oyjZLBWp8oSdlueAlH3swihFaGLH29s5a4kivdWk3RoTB
	 cMzexQ8DPeZkcdc77HgDpvZw51CkEsJrGqzZ8jAwp/s9bthYjh0FXbYwmWMkFMl3m4G2S
	 p4RknkWAAr0u5dmsfCztRxw/cxOnnQ4jqqUkqkDJxeVws69A7fbSwYtCHG/88jrqchfvz
	 kXHY/iLM2KbNCY7Qu9GtsObV23yISXO2kk88fLYQ/NacKlVsa4gvKNQw65K/WNPVc5l4c
	 C0lwHF4mlPgJJOwbq2evp0FyfP8db1mPpnDVjmA3WYSlz7BBSIEMxjX/qS0t5kuOmHw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796901265;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=IUZZTpFFWdhC6v6O0kZvsGSMk8fJiSwNi0gZ1hxkl+w=;
	b=Es0hgtcB2Qj+BXR4MVVDfX4t8+2ZzaL7KsRmygdufyuM9ctjPPMXIU0gQ3e2zIL0SqW3
	 O7v7+KtSj7p6XqUEDVQ9zfHHXwFvfRtqYMIOE5/BYhrGCe0LVDSJ8S1uegm/3QJSqmNvE
	 P+fb+JBbec+yLKwSBbONEIl1ycIUlAEuA3Cr8z66HNygliw2FrPbpgZI5vLaXJzgTpnEZ
	 553z9qjuSpVyNkW1mQTyAcaV87hrYcR/W8B6dhvQ98Xvn8galopTQ0kS+myf5zOXiAyHg
	 TGrRqYvPwJCL94osi2zTwX9Bo0trKkTKSWxms43kFXKGRg3u9gFtlFISubv3Itn7xmQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796901265;
	bh=IUZZTpFFWdhC6v6O0kZvsGSMk8fJiSwNi0gZ1hxkl+w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=uVnEVlSdyvvPQ+lkIuuRZyN9kOnl/A581koi9b8ShTKMh68WuAnMN6EOB/0rBwLxq
	 JZThFHjbi3miYJZGvaB/FOgKWumOc5MLiWnGk6MoiRDdd9kWjZAVZWS+6wx6DaNIAl
	 5ZjwW60awZpqrqclFEj4bVulEbraubxcFusUIQMNsFrQd/PiQNxe8yeqq2LU2UaM7c
	 2SsHNKhkScBdoYzGIUQ4MFdd97VWQgXHHlBiSg8ttDy71DTImH5zevulOHgkcLEAzY
	 tD7KV3kObafNGmd1+9E24cpuSz9MiFLG7T0kQWvaM9AT21HeE/RViOua04tUeNM3FQ
	 CjI0h6tPhvOCA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 719A440C36;
	Thu, 10 Dec 2026 11:14:25 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 724A147A
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 11:14:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 6F05281FC3
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 11:14:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mJlKLhr5YZje for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 11:14:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6506381FB3
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::431"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::431; helo=mail-wr1-x431.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=OEPqYkhr
Received: from mail-wr1-x431.google.com (mail-wr1-x431.google.com
 [IPv6:2a00:1450:4864:20::431])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 6506381FB3
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 11:14:17 +0000 (UTC)
Received: by mail-wr1-x431.google.com with SMTP id
 ffacd0b85a97d-491846221ffso1877133f8f.3
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 03:14:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796901256; x=1797506056;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=IUZZTpFFWdhC6v6O0kZvsGSMk8fJiSwNi0gZ1hxkl+w=;
 b=OEPqYkhrZuh1v9CJjI1+8fjLQGsNwvx8owkWkYCwOJYVP/EIpE0vg24Bft0DGOJ2OK
 0nLWaJLnVBCfKR9hMubJURxd4dc97koDkEZSCs1jD/MM6MTVmVx32kGL2h3QIAPjvuoe
 3/wxlOl3klgDoE6dNA8C4S5rjXv2kUEMtQQfWQBVkc7kvLDsSw9bAQDyImC9eHH1iNXi
 sOwtdL8Ci2xyanWGVerpPzHsqSGB9duRK507jCo5Luc0ogR2XHtUpBljMENpwICAOf9/
 OTqs4G/2DU1wWmHlxUEilVD5ozE34ValW7UsWHmcReYUlExhnReRgGBvRNBlrjWCQEQa
 Fhvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796901256; x=1797506056;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=IUZZTpFFWdhC6v6O0kZvsGSMk8fJiSwNi0gZ1hxkl+w=;
 b=fWzlOrj6Blc5Yv7lqsxYj46LXC2kzCIPRN173BFH9ReKFu3FFwL1sEgDWoxrY6WXxo
 0W6R3u7YiwAmS0JcW5eJhGpElshG+DxfHevQmoPkOtGqaSUirZzK0xX14yKjpOWB1YLZ
 SvGx45bENNa9STutf04EyEZBOpV/ynjAwH37l7VwgD4QfwwhDRcM2LfJySd9PhUFqhVB
 aQ5MQ+wqnmxeu1284HS02dqu1p1YTYslzeYlpVB7WNnVU8XrMj2P3Efxn0nV/+HdFPio
 eGjr3LH5sOkMBxKdMVBw7mqynjKv5OinZI82K4KM911XLjlzYxoJ1fkL0V10kOmC2/m1
 TyTA==
X-Gm-Message-State: AB4q+uGFAHUP1TJ05v9yqBfg6DukOibCPpi7ZqQfLTrJ+F1SHsVK6cPV
 yn3UnPcsHfOAgF4wwJQI0Qlu3h36A5+lK5LtQzmKOW2nFJVtWxtI64HcjyiGNzHCGUk=
X-Gm-Gg: AZFdTZe4AtH6JF6aOrpQ+qU2lShKklttu58oxpMPTaJiJizF7NZgimtdEMR7rID3HYR
 K4VJ86I9RBTZBHkNVWtCkF+KEZLHTkll5Mze6ffCDlD0sQsd4E7YL2tBjE6lcvK7WC9zkeqKRs5
 DgLE32UPOh6WyH3es9Agm6Zjyw//GeO29BB+fkFhJ7vgRuL8jNMHJXR/PLJPTGkr/EKAWuPoDAO
 eTKH2iEyudq6W9QdwDtfS9g12N08vkuwxiI1kiu57ToJO98C6q4s8n41QZqhjjnDIuyCxN/tUyz
 +fOO50CIQ5JL91DfDhIZH7TtBL5ufQ8fUpXicxCZJAmJPvWc4hEnL7vm4kOdcchQwu9XvU4+cia
 CVdvbq+zJJBIuATFc/UAvS+sOWEp9JKSJnbA7RYUzSKSKKCDRGeVaakxhGni6aSSRKqMOO3bnrr
 LAcEa+Ku2fSLTMj9UHTuwCCV8OKzGt5kYZqdGeI+VXt1K6dZfcvHz97BuyoxtR7/mjD8QfAv+HY
 sKgSkn3QeTtYJLmGM8n3thw96cwV/6EI5KveM2YM4Y0rIDxG5T29lOWGQVLATVA11LlBXYovKUD
 aFUSXh8rvBhzO4jFDhA1l7ZglbPCYN16Hi/NAzkSMwW/VzO2elw=
X-Received: by 2002:a05:6000:4608:b0:4ab:f5b0:a7fa with SMTP id
 ffacd0b85a97d-4e04c20a339mr10771791f8f.33.1796901256170; 
 Thu, 10 Dec 2026 03:14:16 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e029c81365sm12676324f8f.52.2026.12.10.03.14.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 03:14:15 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Kever Yang <kever.yang@rock-chips.com>,
 Jonas Karlman <jonas@kwiboo.se>, Quentin Schulz <u-boot@0leil.net>,
 Simon Glass <sjg@chromium.org>, Fabio Estevam <festevam@gmail.com>,
 Fabio Estevam <festevam@nabladev.com>,
 Elaine Zhang <zhangqing@rock-chips.com>,
 Ye Zhang <ye.zhang@rock-chips.com>, Lukasz Majewski <lukma@nabladev.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Johan Jonker <jbx6244@gmail.com>, Chris Packham <judge.packham@gmail.com>,
 Adam Ford <aford173@gmail.com>, Neil Armstrong <neil.armstrong@linaro.org>,
 Bastien Curutchet <bastien.curutchet@bootlin.com>,
 Carlo Caione <ccaione@baylibre.com>, Coia Prant <coiaprant@gmail.com>,
 Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [RFC PATCH v4 09/11] rockchip: Support legacy images when booting
 from RAM
Date: Thu, 10 Dec 2026 12:13:55 +0100
Message-ID: <5c822c950a96310dbacba2c5627c43e4abe1c0af.1796900951.git.angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796900951.git.angelo.compagnucci@gmail.com>
References: <cover.1796900951.git.angelo.compagnucci@gmail.com>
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

From: Simon Glass <sjg@chromium.org>

The ramboot loader used for maskrom-mode USB boot only handles FIT
payloads, but the maskrom usb472 image contains a legacy image on
32-bit boards without OP-TEE, since the FIT template requires either
TF-A or OP-TEE. Such boards print 'Trying to boot from RAM' and then
hang.

Use the binman payload symbols to locate a legacy image placed
directly after SPL and load it with spl_load(). This allows boards
like the Luckfox Pico Mini and the Omega4 to run U-Boot entirely from
RAM in maskrom mode

Signed-off-by: Simon Glass <sjg@chromium.org>
Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
(no changes since v1)

 arch/arm/mach-rockchip/spl.c | 53 +++++++++++++++++++++++-------------
 1 file changed, 34 insertions(+), 19 deletions(-)

diff --git a/arch/arm/mach-rockchip/spl.c b/arch/arm/mach-rockchip/spl.c
index e989c148079..1322fc000b0 100644
--- a/arch/arm/mach-rockchip/spl.c
+++ b/arch/arm/mach-rockchip/spl.c
@@ -14,6 +14,7 @@
 #include <mapmem.h>
 #include <ram.h>
 #include <spl.h>
+#include <spl_load.h>
 #include <asm/arch-rockchip/bootrom.h>
 #include <asm/arch-rockchip/timer.h>
 #include <asm/global_data.h>
@@ -153,15 +154,14 @@ void spl_board_prepare_for_boot(void)
 	cleanup_before_linux();
 }
 
-#if CONFIG_IS_ENABLED(RAM_DEVICE) && IS_ENABLED(CONFIG_SPL_LOAD_FIT)
+#if CONFIG_IS_ENABLED(RAM_DEVICE)
 binman_sym_declare_optional(ulong, payload, image_pos);
 binman_sym_declare_optional(ulong, payload, size);
 
 static ulong ramboot_load_read(struct spl_load_info *load, ulong sector,
 			       ulong count, void *buf)
 {
-	ulong addr = IF_ENABLED_INT(CONFIG_SPL_LOAD_FIT,
-				    CONFIG_SPL_LOAD_FIT_ADDRESS);
+	ulong addr = (ulong)load->priv;
 
 	memcpy(buf, map_sysmem(addr + sector, 0), count);
 	return count;
@@ -170,29 +170,44 @@ static ulong ramboot_load_read(struct spl_load_info *load, ulong sector,
 static int ramboot_load_image(struct spl_image_info *spl_image,
 			      struct spl_boot_device *bootdev)
 {
-	struct legacy_img_hdr *header;
-	ulong addr = IF_ENABLED_INT(CONFIG_SPL_LOAD_FIT,
-				    CONFIG_SPL_LOAD_FIT_ADDRESS);
 	ulong image_pos = binman_sym(ulong, payload, image_pos);
 	ulong size = binman_sym(ulong, payload, size);
+	struct legacy_img_hdr *header;
+	struct spl_load_info load;
+
+	if (IS_ENABLED(CONFIG_SPL_LOAD_FIT)) {
+		ulong addr = IF_ENABLED_INT(CONFIG_SPL_LOAD_FIT,
+					    CONFIG_SPL_LOAD_FIT_ADDRESS);
+
+		if (addr == CFG_SYS_SDRAM_BASE || addr == CONFIG_SPL_TEXT_BASE)
+			return -ENODEV;
+
+		if (image_pos != BINMAN_SYM_MISSING &&
+		    size != BINMAN_SYM_MISSING) {
+			header = map_sysmem(image_pos, 0);
+			if (image_get_magic(header) == FDT_MAGIC) {
+				memmove(map_sysmem(addr, 0), header, size);
+				memset(header, 0, sizeof(*header));
+			}
+		}
 
-	if (addr == CFG_SYS_SDRAM_BASE || addr == CONFIG_SPL_TEXT_BASE)
-		return -ENODEV;
-
-	if (image_pos != BINMAN_SYM_MISSING && size != BINMAN_SYM_MISSING) {
-		header = map_sysmem(image_pos, 0);
+		header = map_sysmem(addr, 0);
 		if (image_get_magic(header) == FDT_MAGIC) {
-			memmove(map_sysmem(addr, 0), header, size);
-			memset(header, 0, sizeof(*header));
+			spl_load_init(&load, ramboot_load_read,
+				      map_sysmem(addr, 0), 1);
+			return spl_load_simple_fit(spl_image, &load, 0,
+						   header);
 		}
 	}
 
-	header = map_sysmem(addr, 0);
-	if (image_get_magic(header) == FDT_MAGIC) {
-		struct spl_load_info load;
-
-		spl_load_init(&load, ramboot_load_read, NULL, 1);
-		return spl_load_simple_fit(spl_image, &load, 0, header);
+	/* Fall back to a legacy image placed directly after SPL */
+	if (image_pos != BINMAN_SYM_MISSING && size != BINMAN_SYM_MISSING) {
+		header = map_sysmem(image_pos, 0);
+		if (image_get_magic(header) == IH_MAGIC) {
+			spl_load_init(&load, ramboot_load_read,
+				      map_sysmem(image_pos, 0), 1);
+			return spl_load(spl_image, bootdev, &load, size, 0);
+		}
 	}
 
 	return -ENODEV;
-- 
2.53.0

