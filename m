Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59213606A31D
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 20:00:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ymMGSK83;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=VxiobNMV
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2DFFE60667;
	Mon,  7 Dec 2026 20:00:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hgNpw2xkwOWt; Mon,  7 Dec 2026 20:00:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 514546065E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796673621;
	b=abBNUBqEHc+VI8PM55ASSW8ad/5ylEWhGrTZmCqBqbA3cvEExGA7glrWeyk4aQFjr8Nl
	 dn+5swIIFKFmTVu+nhxomdloVohKlcN6VLIgF5fFRvSBQby6rGrBTbtyv1LNbK20Jc0S2
	 uwa+5+emfnE6es394SfNunkYWHNkpFET4+ERxGeh1MuGmlHlHUzLn+p4gP5qdnV1MPk17
	 U3N4HYWtBiCb7hW8lGuwbugt2mFI44m40ZkypuXMjoP/w38RD9KyJiQcJE1ClyTPfN2Gi
	 nCw7EUvVGKzqbD2FKX65e4AKYm/xiCzVPwKbocyojGrpHrfZ7ixCw4Lmf06kkkeaz8w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796673621;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=btzcCzRR+4EK2n6hs9SLwpDkEa3i7/xHI7S+H8W5EQg=;
	b=M7PSRFzYi3kEppYCTejYnzPNEsF8/4vOgGSClmuZNaC6ABoUaX+cAIB92BAEz8mi5GJr
	 cQF1ouM+TWsNvA6AVbzEapiB4JeiHPLJy9oln8EIGKKPMgSKrDm2+2hHFrw/FSoyzDo02
	 IVjYVLJJY4aL5HG7RogcINIW3KMPvAINUl6X7JqrP1VwXZjQmiz/OBYNI+DHRqealnyvP
	 Ac+wm/aSUMgBf8ipg1p+NN14SyeUgCfvx54TGuOSF/SY/n+EI5fhrj0Lal0hGHlFafoDE
	 Q2RnVtkKCybpzaMgI9M/YDVxdnPmxHErZMdIJazAbWKOoPyyvkoDwj8kYvGJMt3kc4w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796673621;
	bh=btzcCzRR+4EK2n6hs9SLwpDkEa3i7/xHI7S+H8W5EQg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ymMGSK83j/qaZGlQp1IVXnljUGOnP47VdQpUrRF0On24oMF+7NG+o9jRht7mvEiJ5
	 w0n4zh8ccztUGCAjDX3EVvsr58UdY8b208NPTLgVb4sMqcEXdcFOe/15VuL9eSI/sC
	 e8ha8E6BeX2cojH66IWDhFJHnIOm5PmH4mCxx0CqKE5cdO+/S4Biin7Dx+2xdIKIK7
	 n0uAOvIuCRDkd9DWBPwSOjnbvkzP43UZlujAjKVdZYI7cUVlMfCDugRwaLIdtMHb7h
	 AiEMc86xQ832OeVwnnj+SiTLr3AeFWaF5Cm3MJb1gSwgbLASpm4FxBiVAyy2pXZKNN
	 atQe5eyI85vkw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 514546065E;
	Mon,  7 Dec 2026 20:00:21 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id D7E0E372
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 20:00:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id BD06180E70
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 20:00:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LkUmL5PbGBRD for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 20:00:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D280A80DF6
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c34"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c34; helo=mail-oo1-xc34.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=VxiobNMV
Received: from mail-oo1-xc34.google.com (mail-oo1-xc34.google.com
 [IPv6:2607:f8b0:4864:20::c34])
 by smtp1.osuosl.org (Postfix) with ESMTPS id D280A80DF6
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 20:00:18 +0000 (UTC)
Received: by mail-oo1-xc34.google.com with SMTP id
 006d021491bc7-6ddef424972so3268313eaf.3
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 12:00:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796673617; x=1797278417;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=btzcCzRR+4EK2n6hs9SLwpDkEa3i7/xHI7S+H8W5EQg=;
 b=VxiobNMVHpZLzR3GyGHYoyC4u+U5Vn5HwgOznQ0uriF/515Am/ZcDk6sfAUg6OJWqe
 1YyK5vOLyh0I+5GsxY5doVTtlwSk/vZUdQtWPgFlux/TXrUz779SE41qgfFDB2MGFVrl
 uTWx3stTcB0bvJlOrda94tMoyeMeEDnJCU1S083u6YrtUd5TEGPKIoN9VvrzqYOPuDGd
 x/lJggKXeTWm+ruvB+mRx0KJJrlD+93QPEsWFVXG/yeQo5zK0bKrjIi6R7dc4y1dy5+1
 0vgx2DUsYuScX7hN9OU0vlT8C9rzt6QDOAITKjytqXWMu6LDca4cVpE6py9fsVNZ/JH4
 l99w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796673617; x=1797278417;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=btzcCzRR+4EK2n6hs9SLwpDkEa3i7/xHI7S+H8W5EQg=;
 b=b0cfqvlAKEJs7lQA/kXHFl8apeni+nlR13ggcGRZN13HKaczK8rIegAsuxmruxt8za
 wfoN5uRMh+PTFz8T/3FyKIiikhXU2uQ3DjuLJF6mL2NbmxiPDw9UEbTukJVMW5L37pbK
 JCsqNVcmwqrgtIFI/C45GMDVX8t+DRU49AdfYA9DrXVQma1wANjXEpPWLL0nWMpCcXUq
 RER1Pgus+GAw504TAtwUBiIuTTTuqGPYhCHi0xyp2zC26RX9k0TxSfSFQRmYXpcXv0tV
 pkqE51b6rRatxKwvv5GT3g8NLhlwP4bgZZNWnmIuFknvhvfurOZxOnoBsWEfRBcTlLiU
 dO5w==
X-Gm-Message-State: APuU4Z82U0xtqzpNuuoYsq3v5Uh51d0GmT/3ddJx0PiL5D6ENe2tp2NO
 RbOtWUERNggakMVgK+f6B8xB+clA4Ktv27H1COY+8gv5OuMsBJbza0nxxPNOiO4zqlc=
X-Gm-Gg: AZFdTZeOWgYlPm2zJPgl5+wx7Sl6t6hG6znHslqMOF7hpnQeE1JZJDALqHkY/RpOY1M
 R6qb0btatIqdreTbwjkChnHje0t1S+6ykd1ygGu/I54q4XIivGa2qrAycZwH60p4DsKW0SOwqpq
 FC6SarlJ9y1N9nzF+nFH2LshNtlQ3jxgT+ZgCgG9C0ANv4NQwQs9vpJaqqBdga5PotlNghvY9Tp
 RRfnql0IIhvFZr5deZeqO6r96m8W7580Yar/dl10bgeIpZSBt2cd5tURr7g/odka1rD78OSZmBl
 EV8HJFmJe7mJ2Nk9cWjmLT/ERm9w0jeU4omdYtgI15hFfqh1phZ5F4khzYzgAbqO7SRtBNckyc4
 wre/XGptPgxEYOGJwQLOfdFOTG6FuBuGX37lIpkdTMK8vCJUhOj4t4Fl8eu3mxCpq4ZwVnzpza+
 7M6+9xkpgPLQ/PgyKJrs348vdx+FpS7G8S8D+b1nt1D1smb3XFBZekMrETan80lho9ZyaoX/cqE
 E4AcdO3csbYhc4037Ip7o4mLUKcAYQFCTl47OHB/EDYDRyLYnC8/OVRoO4DJmE7nNyIBdsHQ3Bp
 eF/Ffj5a8Si8m0tO17ov/Mq1MWlcGokDPA==
X-Received: by 2002:a05:6820:c752:b0:71a:f64a:2fe2 with SMTP id
 006d021491bc7-71bf2097ceamr6943209eaf.48.1796673617496; 
 Mon, 07 Dec 2026 12:00:17 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:976e:cf51:d4bd:f446])
 by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4e3bea3f11csm8838489fac.4.2026.12.07.12.00.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 12:00:15 -0800 (PST)
From: David Lechner <dlechner@baylibre.com>
Date: Mon, 07 Dec 2026 13:59:11 -0600
Subject: [PATCH 5/8] fastboot: add the SPI flash backend to SPL
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-fastboot-multiple-flash-backends-v1-5-611b03ff70e5@baylibre.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2788; i=dlechner@baylibre.com; 
 h=from:subject:message-id;
 bh=Oiev7+tcFzs0HLG1BkXdgxLhvr9X9Q6rz4R5teK++N8=; 
 b=owEBhAF7/pANAwAKAcLMIAH/AY/AAcsmYgBrFxAuqNRRQCLx0UgA2JgA5rArHnJ+v6fZrlh0L
 9I8UP9PMIyJAUoEAAEKADQWIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCaxcQLhYcZGxlY2huZXJA
 YmF5bGlicmUuY29tAAoJEMLMIAH/AY/A/rAH/RrwWnkNCwzc1QDLvG/5e6VjIPJmNtJjMp+lEfc
 1Xygq6lSoqIrjY6vw6dT/8Xh6jf3UKj5l6vvI75OnLiM9WSiLQRfWT5gwx0UHFPIyrKs8K0ex+G
 ekTP6P+qW5iU+8skQpgvpcxXLN+ZRKgrlqX4bxA62J/Epy1tN8inuDk1sE0PBApJz8pIfGgHZLy
 QkZaHtrm4huy56S7iTSOgmgmI55t1YbYgP50XgVgZTDSo+cONzUy3LvrFg9BT6JwYOZWDl+LWv+
 BOqiaZazMQy51MSfph5cB06d/vJPQSeJJRNPXrK0tk5ZHp85BOhSkYsB8cwh/xBeExoGM2pRmz0
 Gf9U=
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Allow the fastboot SPI flash backend to be built into SPL. It needs the
full SPL SPI flash driver, since the tiny one cannot write, and SPL
environment support, since its partitions are only described by
environment variables.

With this, fastboot running in SPL can also provision boot firmware
kept in SPI NOR flash, alongside a block device or MMC for the operating
system.

Signed-off-by: David Lechner <dlechner@baylibre.com>
---
 doc/android/fastboot.rst |  6 ++++++
 drivers/fastboot/Kconfig | 16 +++++++++++++++-
 2 files changed, 21 insertions(+), 1 deletion(-)

diff --git a/doc/android/fastboot.rst b/doc/android/fastboot.rst
index 22a32b0439c..73df1c27429 100644
--- a/doc/android/fastboot.rst
+++ b/doc/android/fastboot.rst
@@ -114,6 +114,12 @@ Block device flash and erase support is enabled with
 and allocator requirements as the MMC backend. The board must make the device
 available before it starts the session, for example by scanning its SCSI bus.
 
+Flash and erase support for SPI flash is enabled with
+``CONFIG_SPL_FASTBOOT_FLASH_SPI``. It needs the full SPL SPI flash driver,
+not ``CONFIG_SPL_SPI_FLASH_TINY``, which cannot write. Its partitions are only
+described by ``fastboot_raw_partition_<name>`` variables, so it also needs
+``CONFIG_SPL_ENV_SUPPORT``.
+
 SPL reports ``raw`` for ``partition-type`` because it does not add filesystem
 probing for this getvar. The special ``flash:zimage`` path is not available
 because Android boot-image support is not enabled for SPL.
diff --git a/drivers/fastboot/Kconfig b/drivers/fastboot/Kconfig
index f310c6c10ca..fcc060e2965 100644
--- a/drivers/fastboot/Kconfig
+++ b/drivers/fastboot/Kconfig
@@ -371,7 +371,8 @@ endif # FASTBOOT
 
 config SPL_FASTBOOT_FLASH
 	bool
-	default y if SPL_FASTBOOT_FLASH_MMC || SPL_FASTBOOT_FLASH_BLOCK
+	default y if SPL_FASTBOOT_FLASH_MMC || SPL_FASTBOOT_FLASH_BLOCK || \
+		     SPL_FASTBOOT_FLASH_SPI
 	select SPL_IMAGE_SPARSE
 
 config SPL_FASTBOOT_FLASH_MMC
@@ -457,4 +458,17 @@ config SPL_FASTBOOT_FLASH_BLOCK_DEVICE_ID
 	help
 	  The block device number that the SPL fastboot flash backend uses.
 
+config SPL_FASTBOOT_FLASH_SPI
+	bool "Enable fastboot SPI flash flashing in SPL"
+	depends on SPL_FASTBOOT && SPL_DM_SPI_FLASH && SPL_SPI_FLASH_SUPPORT
+	depends on DM_SPI_FLASH
+	depends on !SPL_SPI_FLASH_TINY
+	depends on SPL_ENV_SUPPORT
+	help
+	  Build the fastboot SPI flash flashing backend into SPL. This allows
+	  the fastboot flash and erase commands to operate on regions of the
+	  SPI flash at CONFIG_SF_DEFAULT_BUS and CONFIG_SF_DEFAULT_CS. Each
+	  region is described by a fastboot_raw_partition_<name> environment
+	  variable, so SPL environment support is required.
+
 endmenu

-- 
2.53.0

