Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A69DD606A31C
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 20:00:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=w2oXwywP;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=k91H/Ht7
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 80DCB60674;
	Mon,  7 Dec 2026 20:00:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TtwXE6eFkHY0; Mon,  7 Dec 2026 20:00:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 775A460638
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796673628;
	b=lVlNeAVtq4j+t0tY0461zkYUagXX25XZjRjfrgLH/8jkZdXcKk1gDSfplgbN98YzNnOo
	 lju/IohAFpdIHzX6QMNi65Imhc+rEcVpDS0feaWPrr/sJtq1x00SXmGMdE1MLSi3TobQy
	 usD3s1+0I5UiCfAl8rMRMy0dRh8Lhi+TlPM8443Mu/ntjpdMpyfgCy1u5QpLQbCpvGdMO
	 OcId2LBmp0/ErQcSsy25drLs55QLlUUDBlXnmE38vLTzkupCmlrayVSjE4t55ueHUbxeg
	 acpY5wQup9QAMFANMK1sY/p7OvrDcP2X0PDzwmcBEES5vCMhOxwA+5D/HTzTxeP/upg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796673628;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=+l9m7KaiEJSRZpVeR2DGlKZVVaJ9fj54jMs3U5ap8k8=;
	b=kPbp8vMDjjtC0VHuVSFYWYaW8vJuE/8pWU4JiDpe42YKoSmM3xGeFdn5G1kZygukqgvu
	 sFOiJVKI6gT4h2HfErbWSwpbWJf6bx7bHXzZ0R4NNeDyFM9s5gV53xBvI+n2ZyZiKZMqs
	 QJJ47icnWnPcrlm/1Vann3Sq07huwvXMjCHBUzO6yeF99QFnTfQlupgn2pJ6jlnjyLL7+
	 2CRJwb1PNQd38z0Y2IwkaIc1yjXYwXxO+kTPvbEMY4oYtfk/T2BR8CLPAkzaIZv//yNrm
	 i+W+EIwpnR3t4wcx+4+PHP5fcXJzZSNNOMlaQxld5avSuIyR7QX6zAZQCwxWGw2p7yQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="k91H/Ht7";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796673628;
	bh=+l9m7KaiEJSRZpVeR2DGlKZVVaJ9fj54jMs3U5ap8k8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=w2oXwywPXSc434I2s86goTzWaynk5qmOb9HJSkeRbgHaKLOhP9yZixdTtaPqoekFz
	 6nuPPvGt8ybn+o+LZeVUYvpHppBiocRkca0qPknBdglDvhatI89As88sSw4Z/U9Mw7
	 IAWEgbfNOHsKXN2uhR/QXZV4zpXaBGdtPKrmz3tEr/KH/QPsTKn7IpPWh4gp0bM7Fe
	 AVty7pM+yqmowW4OYqWhougGhn4T8Phm5fr7SjM3B66ziJPPyKcPrvmjPUbfxC5cKh
	 duLS8RutCtdGVos/f5k3ItVf3GdJPDqsflCM2Qa1Vvhc1UduYbfyW/jCBFQGaJNqZC
	 nBZOsaR0UGj+g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 775A460638;
	Mon,  7 Dec 2026 20:00:28 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 0D61CB6C
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 20:00:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id EDD3F6065E
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 20:00:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xUtCvE_A03WA for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 20:00:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 03DF260613
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::33"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::33; helo=mail-oa1-x33.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=k91H/Ht7
Received: from mail-oa1-x33.google.com (mail-oa1-x33.google.com
 [IPv6:2001:4860:4864:20::33])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 03DF260613
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 20:00:25 +0000 (UTC)
Received: by mail-oa1-x33.google.com with SMTP id
 586e51a60fabf-4d3dc583029so2230429fac.0
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 12:00:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796673625; x=1797278425;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+l9m7KaiEJSRZpVeR2DGlKZVVaJ9fj54jMs3U5ap8k8=;
 b=k91H/Ht7tde3G0aLosHEfIEDD3LvNInIw9iAEZvADtTC3pKKk/ZK2haimlxECy3Y5r
 7aIpOq2x5K4xw1fCeZjaNgeOxgGWIvD6sB79H2diemhxm18cy2PDnNsOGXIJVQtvK2Ic
 +FwaNPll5F+BI8yrPg4dH91kxyvdcMWYcw7c7JLjH9YHWxv2w+u0/OZGGWwK61F6rZh1
 ob7/USeD8NqBg6sDEHgtNNWGU5ZYqf41ztmpTUc/Q6nY38nfg9RklkThfYPkOqabdO37
 3D8aKtV3s3t0pmZ0QP7DM2MAsGBuvZKLhscByGbkFD6TtysdkF2mt3F8JsFuWGDPzcPT
 t5BQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796673625; x=1797278425;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=+l9m7KaiEJSRZpVeR2DGlKZVVaJ9fj54jMs3U5ap8k8=;
 b=s4bGA1OzvdYmbaZqCG+7//8HfC03cAr9ccC/cqSeeGo1kv/mgRu1v1rnFYEG8myeTs
 09Cx5XQr9+aoWJW1feZvqZCaeK4XVccZDEYbtlD8dXvEW1i1TEHkx+eT+TlAJGTtkeVT
 VN+ODLvjU4fLjDYJd2p7A7kCtLeFtBxHfOqWmumhfYnUm9h1TJHrD117i9BokwxXT+bB
 HSPlfgv1VNcV6/2VCF+CSLXLSo35hUyGzvTQZ3dIOsXLVmjtFdcEp5OQH4Uij5tA4azv
 hxfv8ylfYtXcDZoomyqxQ/Qi9sO9AMDD3C3Ew4eJpf0nTjYK58NzzP6vDRBkFu5/iu98
 7Myw==
X-Gm-Message-State: APuU4Z/inO1Y6Yz7k6lYsDaKPd6OsJzTbK9VVVRQTcKaPFbzgkoPxVQL
 Q4M687hDpFdnGVEBDLKz4H2Rqpft8+41yTfJpBsjxAII5G9J8b3P1j5RPEG3yTtZ+rM=
X-Gm-Gg: AZFdTZfzoPN45aS4S5XNTLf6XcJar5pqdqxIKPQRaoYWJIu5jN+iSxOTMuXxLEdxToX
 QZbgNHHQWpfOQdUA1V9Dmht5eVyFgcqoy6EFkL4kvsFudtVB74x3Fs/j8Ma1dQlpZ04clgXm9ZY
 khwsvUli+vSpwe72ZZoreO/z7Ma6ZeDoczLsHepCcePN+fZEVpkfo/sVMyf1Tp0fnTnL7HlHinH
 HG15MV+m1asZKYmkyRhWkoS/lLpzYUhZkOCcviAtcQ12EtlhKBgG2aClbgwKFo2osBrMHG674CE
 4TpBj3kwwY+yFHQWA4H0Lg4i62Biy0AuFwpGcjMQ3cSBw97U5uwsU37Myck8Mz6vC+6KZa6P8rZ
 +DsFFgziVrzO9yhmHfyESUWYnZDjp3b8ySXzc8KBdLpy8SJ9hOxYbD46QlQUezgKWkXXL7pRcKk
 YuJQF7JI3ZcYCybbsw1SDvpeHhbHKyBzs/CsZIbW0wuSpEHellZBn3/ZcgN2lPNguo3AZjNf3Bu
 VflXemF935e9szKKMPhrqi3qchxh0slCd9naFIoHwd6LQ6VxLCsmVDFllTj4RjroaJTEPNenqU/
 AGoRbKk05rBV6oWYugUusZgfbhalDJwR4DymyaN8oTVOfU4CP/oIRQI=
X-Received: by 2002:a05:6870:218c:b0:4a9:5bde:8484 with SMTP id
 586e51a60fabf-4e3d7db6fcdmr9524151fac.51.1796673624842; 
 Mon, 07 Dec 2026 12:00:24 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:976e:cf51:d4bd:f446])
 by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4e3bea3f11csm8838489fac.4.2026.12.07.12.00.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 12:00:23 -0800 (PST)
From: David Lechner <dlechner@baylibre.com>
Date: Mon, 07 Dec 2026 13:59:14 -0600
Subject: [PATCH 8/8] fastboot: parse only names that can be device specs as one
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-fastboot-multiple-flash-backends-v1-8-611b03ff70e5@baylibre.com>
References: <20261207-fastboot-multiple-flash-backends-v1-0-611b03ff70e5@baylibre.com>
In-Reply-To: <20261207-fastboot-multiple-flash-backends-v1-0-611b03ff70e5@baylibre.com>
To: Mattijs Korpershoek <mkorpershoek@kernel.org>, 
 Guillaume La Roque <glaroque@baylibre.com>, Tom Rini <trini@konsulko.com>, 
 Peng Fan <peng.fan@nxp.com>, Jaehoon Chung <jh80.chung@samsung.com>, 
 Tanmay Kathpalia <tanmay.kathpalia@altera.com>
Cc: u-boot@lists.u-boot-project.org, Carlo Caione <ccaione@baylibre.com>, 
 Julien Stephan <jstephan@baylibre.com>, 
 David Lechner <dlechner@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=7754; i=dlechner@baylibre.com; 
 h=from:subject:message-id;
 bh=Kg+67IWmB/7/9HQ8M0v5ca//fE7SpECrBba9gqaM6u8=; 
 b=owEBhAF7/pANAwAKAcLMIAH/AY/AAcsmYgBrFxA8lz11IyqLOyhjxsFsgZQrHgFQFGcXWF+6i
 7F/rC9GbIKJAUoEAAEKADQWIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCaxcQPBYcZGxlY2huZXJA
 YmF5bGlicmUuY29tAAoJEMLMIAH/AY/A7w4H/0sLcLI0xiBPMCHF1ayuV+ryE3HNVZ/56JyHvGY
 eCA289ZPU8XZEQVFVdEKu/EcEUUB3+1DwcoMCtH7piiPRvPyFlwPPV81uzt5bqd1tgffV/N6vLb
 +8Cc4lremIYLUy92+fpZYtjAli9I2B7tDy04HXyHFPVmmQvLLzvVmYgTpkb1jkmPFWE4z8Vt9DT
 /xydE1avkQwBpl8LpY6CxEMsfwPbTUDdUt5SDH9NgCN9073GreB4guFRrGRLAEWujzaZl89MFDu
 wNOJuufVQzw7tCUg30RRJfljF3gocBD2Mu+Rd2wZTGvIP6XWs3ZSoXLZOyOWffQo4c2JppOs2LA
 zTOY=
X-Developer-Key: i=dlechner@baylibre.com; a=openpgp;
 fpr=8A73D82A6A1F509907F373881F8AF88C82F77C03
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

Make the block and MMC backends parse a name as a device spec, when it is
not one of their partitions, only if it contains '#' or ':' or starts
with a digit.

Both backends fall back to parsing such a name as a device spec, as in
"0:1" or "0#misc". When the name is not one, that prints "** Bad device
specification ... **" and "Couldn't find partition ...". Probes for
names that do not exist printed both lines, for example "getvar
has-slot", which asks for "<name>_a". The block backend is asked first,
so "fastboot flash nor_fip_a" printed them too before the SPI flash
backend successfully wrote the partition.

For a name that is not a device spec, the MMC backend now answers "no
such partition" instead of the failure of the device spec parse.

A device number with a hex letter, such as "a" or "a.1", now needs the
':' form ("a:", "a.1:"), and "-" no longer selects $bootdevice.

Signed-off-by: David Lechner <dlechner@baylibre.com>
---
 drivers/fastboot/fb_block.c  |  5 +++++
 drivers/fastboot/fb_common.c |  7 +++++++
 drivers/fastboot/fb_mmc.c    |  3 +++
 include/fastboot-internal.h  | 19 +++++++++++++++++
 include/fb_block.h           |  5 +++--
 test/dm/fastboot.c           | 50 ++++++++++++++++++++++++++++++++++++++++++++
 6 files changed, 87 insertions(+), 2 deletions(-)

diff --git a/drivers/fastboot/fb_block.c b/drivers/fastboot/fb_block.c
index 3555fef9ac4..203257c020a 100644
--- a/drivers/fastboot/fb_block.c
+++ b/drivers/fastboot/fb_block.c
@@ -178,6 +178,11 @@ int fastboot_block_get_part_info(const char *part_name,
 			return ret;
 	}
 
+	if (!fastboot_is_dev_spec(part_name)) {
+		fastboot_fail("failed to get partition info", response);
+		return -ENOENT;
+	}
+
 	/* Then try <dev>#<partname> or <dev>:<partnum> */
 	ret = part_get_info_by_dev_and_name_or_num(interface, part_name,
 						   dev_desc, part_info, true);
diff --git a/drivers/fastboot/fb_common.c b/drivers/fastboot/fb_common.c
index 59a08018a79..e21391c6293 100644
--- a/drivers/fastboot/fb_common.c
+++ b/drivers/fastboot/fb_common.c
@@ -18,6 +18,8 @@
 #include <fastboot-internal.h>
 #include <net.h>
 #include <vsprintf.h>
+#include <linux/ctype.h>
+#include <linux/string.h>
 
 /**
  * fastboot_buf_addr - base address of the fastboot download buffer
@@ -81,6 +83,11 @@ void fastboot_okay(const char *reason, char *response)
 		fastboot_response("OKAY", response, NULL);
 }
 
+bool fastboot_is_dev_spec(const char *name)
+{
+	return isdigit(name[0]) || strpbrk(name, "#:");
+}
+
 /**
  * fastboot_set_reboot_flag() - Set flag to indicate reboot-bootloader
  *
diff --git a/drivers/fastboot/fb_mmc.c b/drivers/fastboot/fb_mmc.c
index 72d13ae8fcd..43458662c60 100644
--- a/drivers/fastboot/fb_mmc.c
+++ b/drivers/fastboot/fb_mmc.c
@@ -94,6 +94,9 @@ static int do_get_part_info(struct blk_desc **dev_desc, const char *name,
 			return ret;
 	}
 
+	if (!fastboot_is_dev_spec(name))
+		return *dev_desc ? -ENOENT : -ENODEV;
+
 	/* Then try dev.hwpart:part */
 	ret = part_get_info_by_dev_and_name_or_num("mmc", name, dev_desc,
 						   info, true);
diff --git a/include/fastboot-internal.h b/include/fastboot-internal.h
index 41411601da3..6eca9f78065 100644
--- a/include/fastboot-internal.h
+++ b/include/fastboot-internal.h
@@ -3,6 +3,8 @@
 #ifndef _FASTBOOT_INTERNAL_H_
 #define _FASTBOOT_INTERNAL_H_
 
+#include <linux/types.h>
+
 /**
  * fastboot_buf_addr - base address of the fastboot download buffer
  */
@@ -43,4 +45,21 @@ void fastboot_getvar_all(char *response);
  */
 void fastboot_getvar(char *cmd_parameter, char *response);
 
+/**
+ * fastboot_is_dev_spec() - Check whether a name can be a device spec
+ *
+ * The block and MMC flash backends also accept a device and partition in
+ * place of a partition name, as "<dev>#<partname>" or
+ * "<dev>[.<hwpart>][:<part>]". Only a name containing '#' or ':' or
+ * starting with a decimal digit is parsed as one. A device number with a
+ * hex letter needs the ':' form, as in "a:" or "a.1:". This way a name that
+ * is not a partition of either backend, such as one probed by "getvar
+ * has-slot" or one of another backend, fails without printing a device spec
+ * error.
+ *
+ * @name: Name sent by the host
+ * Return: true if @name may be a device spec
+ */
+bool fastboot_is_dev_spec(const char *name);
+
 #endif
diff --git a/include/fb_block.h b/include/fb_block.h
index 5c9aedc6a02..fc2532eedf2 100644
--- a/include/fb_block.h
+++ b/include/fb_block.h
@@ -27,8 +27,9 @@ int fastboot_block_get_disk(const char *name, struct blk_desc **dev_desc);
  * fastboot_block_get_part_info() - Lookup block partition by name
  *
  * The partition is first looked up by name on the default device. If that
- * fails, @part_name is parsed as "<dev>#<partname>" or "<dev>:<partnum>",
- * as done by part_get_info_by_dev_and_name_or_num().
+ * fails and fastboot_is_dev_spec() allows it, @part_name is parsed as
+ * "<dev>#<partname>" or "<dev>:<partnum>", as done by
+ * part_get_info_by_dev_and_name_or_num().
  *
  * @part_name: Named partition to lookup
  * @dev_desc: Pointer to returned blk_desc pointer
diff --git a/test/dm/fastboot.c b/test/dm/fastboot.c
index a0afefa18c2..aeeaa01ac8c 100644
--- a/test/dm/fastboot.c
+++ b/test/dm/fastboot.c
@@ -4,9 +4,11 @@
  */
 
 #include <blk.h>
+#include <console.h>
 #include <dm.h>
 #include <env.h>
 #include <fastboot.h>
+#include <fastboot-internal.h>
 #include <fb_block.h>
 #include <fb_mmc.h>
 #include <malloc.h>
@@ -66,6 +68,11 @@ static int dm_test_fastboot_mmc_part(struct unit_test_state *uts)
 	ut_assertok(env_set(FB_ALIAS_PREFIX "test3", "test1"));
 	ut_asserteq(1, fastboot_mmc_get_part_info("test3", &fb_dev_desc,
 						  &part_info, response));
+
+	/* An alias may name a device and partition */
+	ut_assertok(env_set(FB_ALIAS_PREFIX "test3", "0:2"));
+	ut_asserteq(2, fastboot_mmc_get_part_info("test3", &fb_dev_desc,
+						  &part_info, response));
 	ut_assertok(env_set(FB_ALIAS_PREFIX "test3", NULL));
 
 	/* "New" partition labels */
@@ -387,4 +394,47 @@ static int dm_test_fastboot_backends(struct unit_test_state *uts)
 	return 0;
 }
 DM_TEST(dm_test_fastboot_backends, UTF_SCAN_PDATA | UTF_SCAN_FDT);
+
+/* Only names that can be device specs are parsed as one */
+static int dm_test_fastboot_dev_spec(struct unit_test_state *uts)
+{
+	char response[FASTBOOT_RESPONSE_LEN];
+	struct blk_desc *mmc0, *mmc2;
+	struct disk_partition mmc_part = {
+		.start = 48,
+		.size = 1,
+		.name = "test1",
+	};
+	struct disk_partition blk_part = {
+		.start = 48,
+		.size = 2,
+		.name = "blk1",
+	};
+
+	ut_assert(fastboot_is_dev_spec("0"));
+	ut_assert(fastboot_is_dev_spec("0.1:2"));
+	ut_assert(fastboot_is_dev_spec("#misc"));
+	ut_assert(!fastboot_is_dev_spec("misc"));
+	ut_assert(!fastboot_is_dev_spec("mmc0boot0_a"));
+
+	ut_assertok(blk_get_device_by_str("mmc", "0", &mmc0));
+	ut_asserteq(2, blk_get_device_by_str("mmc", "2", &mmc2));
+	ut_assertok(fastboot_test_gpt(uts, mmc0, &mmc_part));
+	ut_assertok(fastboot_test_gpt(uts, mmc2, &blk_part));
+
+	/* Probes like those of "getvar has-slot" print nothing */
+	console_record_reset_enable();
+	fb_run("getvar:partition-size:mmc0boot0_a", response);
+	ut_asserteq_mem("FAIL", response, 4);
+	fb_run("getvar:has-slot:test1", response);
+	ut_asserteq_str("OKAYno", response);
+	ut_assert_console_end();
+
+	/* A device spec still works */
+	fb_run("getvar:partition-size:0:1", response);
+	ut_asserteq_str("OKAY0x0000000000000200", response);
+
+	return 0;
+}
+DM_TEST(dm_test_fastboot_dev_spec, UTF_SCAN_PDATA | UTF_SCAN_FDT | UTF_CONSOLE);
 #endif

-- 
2.53.0

