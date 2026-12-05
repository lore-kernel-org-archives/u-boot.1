Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 700D9606A330
	for <u-boot@archiver.kernel.org>; Sat,  5 Dec 2026 15:59:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=hnp6RnWF;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cEEW6ZoJ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4F23B60642;
	Sat,  5 Dec 2026 15:59:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id il6fBRTuU7dW; Sat,  5 Dec 2026 15:59:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8F2326068F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796486344;
	b=pq6H26VuKOnPMPIH4Fh6qqOyufhTV0wpAL8MBGtjDZ8vZW3AcQZVPeYpfujK/u6CZd5s
	 CytnwUbQ+optJAXRa103OPi1qZpnzfiNdhAl+0MEAqCGbjbPD5BkdIE92J1MIybcHHr3Y
	 BRB0ZYWtuAtpO15BmaTsQ05y8BCVyburGqadjEmw/tnkqBcMdxaqNW+rJnBi+xGLPk/2c
	 HYq2Pyz4IB+VppqGUAikkd3HB6nKaNpQA8cMgDwz+Bb7AEF6yQjX1QpwP2kwtLXT8T6uy
	 /DkFp9tWfk2ESK08MxMvWGa1uOZFA1AqPMdGLamf86QCldsYmh0ISyF6sN0/QvwXhVw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796486344;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=nstpHQ8hL4Vo1HfmzyvYpNPlmTcWG55nWedAlzH/VXw=;
	b=tSC6UeQpju/kYBIsnBcm647Xixy8y44VGf1u9BOUqZtcEY4KAJkmE3evmMYXtJX9ntM1
	 7NSCS6JMgOnriW93rBjBQVEdlq48UYxb239wJ8e029Jv0sfBFM4pSSN7HaHJsWqmD80nz
	 1Pdr2nbYYYpBbEYVqMlWOxaphlid78QvWaZ9NfioP0hMuT5UzbAWgDbu4l1fi+Ewfur2M
	 PyCe7g7fv3+lFDefOfdLq725sNaZc92mTr1EkFRORscqDQhYL60/LJrtGwvC4DYPqaZpP
	 pa656GHnFSd69xD++3F6UC1+QolEgilAaRXVEyMYSyWby9cc9wsm1+mbscZnI9a8wGg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796486344;
	bh=nstpHQ8hL4Vo1HfmzyvYpNPlmTcWG55nWedAlzH/VXw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=hnp6RnWF3lAaDR0EHBSaijcdenjrWOUlcYRY+rPjon05Vc9DV21L9tuyiQbQD4Wmi
	 DqGFPEqkBAfh2M+j4lkSVGvSHFpae++TUC5oluSMhYutT6xSzDHSXgyvTjL+/kN6K2
	 PEs7ui87cvkPRyLKeVWjy8Cv+3dqe0McBV8ocOvWQ1zyQVCqaj8Wp5AYhNiY+/X0LG
	 wlXikzSc/ceMJzZtYP63OF30pgfwfIOkPTmmf48Ey8NXPZkbcYAqBkPHRRDiCJLs5T
	 RtL3g8dA7FYsPTuCivSraKGurVfafafebMHIATTKEhcrD43em9jRBGlbENqyMtWi54
	 TpWf0gn26ZXUA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8F2326068F;
	Sat,  5 Dec 2026 15:59:04 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 7BA992A8
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 15:26:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 6D57F4072B
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 15:26:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HYgaxTWFT4Nb for <u-boot@lists.u-boot-project.org>;
 Sat,  5 Dec 2026 15:26:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org CF7A5406CF
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::435"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::435; helo=mail-pf1-x435.google.com;
 envelope-from=iuncuim@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=cEEW6ZoJ
Received: from mail-pf1-x435.google.com (mail-pf1-x435.google.com
 [IPv6:2607:f8b0:4864:20::435])
 by smtp4.osuosl.org (Postfix) with ESMTPS id CF7A5406CF
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 15:26:45 +0000 (UTC)
Received: by mail-pf1-x435.google.com with SMTP id
 d2e1a72fcca58-8e060f22dc2so79303b3a.0
 for <u-boot@lists.u-boot-project.org>; Sat, 05 Dec 2026 07:26:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796484405; x=1797089205;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=nstpHQ8hL4Vo1HfmzyvYpNPlmTcWG55nWedAlzH/VXw=;
 b=cEEW6ZoJSS9TEVU5moQz60V4zRM1ENDTyY4JjAVYnfGBorZArxY7nCljUSJ+TbCKaK
 mYYZ4OZ6foETVrkE8fgvSNfGcPKfCIa56MSDBy3r/2rivIBAuJ1+RUV0I6bKIe2yuFR+
 /hrl5ukPj2kB5vsXeLO8sZvueuBSS8g0iEoMTpKkZORl1aGwC+clK00c1+H0Q+zzxE3z
 2XaePfRS4QNwCAssBAhdk3ib2mKJevxJQqhbKQR0JuPHl54rgWdAMyN5O++CebUBTeEa
 tlFhppQqkfyr6/8kaPDxIHgs0l315DBpO5sqn3NIwFoS/KTW1oKPFRZFLUwEwzk1FXpp
 Qs7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796484405; x=1797089205;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=nstpHQ8hL4Vo1HfmzyvYpNPlmTcWG55nWedAlzH/VXw=;
 b=z0RaKvOQhwGI8LuctorNxsk9v7GE8CdytZUO0GdOvgPayiJlSoth+Aywgs+/2KNMC4
 tzKG2TCl70ZK9ROEdRJ3N7QItqinItykGk9LCLhsIqc47KjOdDRbv5zN0gl6qHc5/vsW
 IWrc65erPAmy3mw2V0pEnCGEX9ax1FanXS60dZS7y/BjCKaAp+dqXdYpFqFSKXA3awxM
 ytdeTP9wC1E7EmmJBBVq6efIXT6FANmNVP4XxlKy/2LlOIxglgLOnBAzOJb9mQTdZKdj
 qQmApSN17rnajy/Pxsd8U9kfV94YbfHVzuRmq/wJ0+6f6VuRZjFYes+GSVp8uCX5ObTd
 Iozw==
X-Gm-Message-State: AB4q+uEvBt4qiC9L0ZDKXIMKMixkkxQPVzQnf2titMDooOVpcM+/h+ky
 4mkejZn0xcUSxTovhAHyfikMO0z3dMOnYH30M37Kiw23A1Zd44V5Ocl+UzDGGBz6
X-Gm-Gg: AZFdTZfYmHNzc+KW+QSGFkypVBrn3MUbHTG+jxvQ0NMLjM4VYH0+5wTd7vgEYk8o3g+
 KmLBpiUBU12NvVJWK0KJw2um9OlgZYgbKBvfR46yqKBx+dvDpJHV7L+EwtzPnRLP95QqTiyujPE
 qWY6XJbm+sMjFsclSuJCKP8h/tmjNTlmSqz1VMLdX8PsKIg13kFZ03hCFDkfJ0Ci8l++ZGHij/T
 KfMcEkFhF6nfmPJvJgSSg+pYT/M3OstFc7lnUhQzaE8R/kdOLEkhVqlZW2ksaT9ej9HO8VmHKdD
 eKm/oM9renbb11Nb5yRHrylTidS6sYIywy03/VnA3ymxzaOC3k9vID5vME3UbKNVHLEBjSPbMHu
 RFs21g/yV/e/cgVg08epknmPmZW1UWuTvLsNF/Vj0W/wLLaC5M7lrN41rDs5MtcaJ1etVBXZ41L
 lITx7DFky6kHf0RrSpeOb9Qw+1mNxYrr2bvY1tgRBm54mp9UcfM7YVAmIEHhhdoNR4nXQ2tGy86
 09lTtgUo2EkdpZzArWllJgkBdTi0ym1KqnxhHGcRYFgSoNkbOSivOuyOLFuLY3DPnAxDYwN
X-Received: by 2002:a17:90b:3d8d:b0:3ac:17c:6e89 with SMTP id
 98e67ed59e1d1-3b5e0603ab7mr4176667a91.19.1796484405053; 
 Sat, 05 Dec 2026 07:26:45 -0800 (PST)
Received: from archlinux ([2605:e440:15::152])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5ddc36965sm9066455a91.8.2026.12.05.07.26.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 07:26:44 -0800 (PST)
From: Mikhail Kalashnikov <iuncuim@gmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Andre Przywara <andre.przywara@arm.com>,
 Jernej Skrabec <jernej.skrabec@gmail.com>, Tom Rini <trini@konsulko.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Hans de Goede <hdegoede@redhat.com>
Subject: [PATCH 5/5] sunxi: add Teclast P85T defconfig
Date: Sat,  5 Dec 2026 23:26:29 +0800
Message-ID: <d1d367248d272aec84f60f213b3f9ccffd2cc5dc.1796482286.git.iuncuim@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796482286.git.iuncuim@gmail.com>
References: <cover.1796482286.git.iuncuim@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sat, 05 Dec 2026 15:58:28 +0000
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

Add a defconfig for the Teclast P85T. It selects the A523 DRAM
controller with LPDDR3 timings, eMMC, the AXP717 PMIC and USB.

The board DTS is local for now because it has not been merged into
the Linux DT tree yet; CONFIG_OF_UPSTREAM is therefore disabled.

The DRAM frequency should be 792 MHz. The ODT/timing values currently
used are safe fallbacks; the real vendor values are:

CONFIG_DRAM_SUNXI_ODT_EN=0x80808080
CONFIG_DRAM_SUNXI_TPR11=0x8f919190
CONFIG_DRAM_SUNXI_TPR12=0x22222723

Signed-off-by: Mikhail Kalashnikov <iuncuim@gmail.com>
---
 board/sunxi/MAINTAINERS        |  6 ++++++
 configs/teclast-p85t_defconfig | 35 ++++++++++++++++++++++++++++++++++
 2 files changed, 41 insertions(+)
 create mode 100644 configs/teclast-p85t_defconfig

diff --git a/board/sunxi/MAINTAINERS b/board/sunxi/MAINTAINERS
index 344f52ea325..efc3280405b 100644
--- a/board/sunxi/MAINTAINERS
+++ b/board/sunxi/MAINTAINERS
@@ -599,6 +599,12 @@ M:	Maxime Ripard <mripard@kernel.org>
 S:	Maintained
 F:	configs/tbs_a711_defconfig
 
+TECLAST P85T TABLET
+M:	Mikhail Kalashnikov <iuncuim@gmail.com>
+S:	Maintained
+F:	configs/teclast-p85t_defconfig
+F:	arch/arm/dts/sun55i-a523-teclast-p85t.dts
+
 TRANSPEED 8K618-T BOARD
 M:	Nick Alilovic <nickalilovic@gmail.com>
 S:	Maintained
diff --git a/configs/teclast-p85t_defconfig b/configs/teclast-p85t_defconfig
new file mode 100644
index 00000000000..46fe8be76e4
--- /dev/null
+++ b/configs/teclast-p85t_defconfig
@@ -0,0 +1,35 @@
+CONFIG_ARM=y
+CONFIG_ARCH_SUNXI=y
+CONFIG_DEFAULT_DEVICE_TREE="sun55i-a523-teclast-p85t"
+CONFIG_DRAM_CLK=360
+CONFIG_SPL=y
+CONFIG_DRAM_SUNXI_DX_ODT=0x08080808
+CONFIG_DRAM_SUNXI_DX_DRI=0x0e0e0e0e
+CONFIG_DRAM_SUNXI_CA_DRI=0x1818
+CONFIG_DRAM_SUNXI_ODT_EN=0x68686868
+CONFIG_DRAM_SUNXI_TPR0=0x80807880
+CONFIG_DRAM_SUNXI_TPR1=0x80000000
+CONFIG_DRAM_SUNXI_TPR6=0xb80000
+CONFIG_DRAM_SUNXI_TPR10=0x882f777a
+CONFIG_DRAM_SUNXI_TPR11=0x68686868
+CONFIG_DRAM_SUNXI_TPR12=0x0c0b0a0d
+CONFIG_DRAM_SUNXI_TPR14=0x50505050
+CONFIG_MACH_SUN55I_A523=y
+CONFIG_SUNXI_DRAM_A523_LPDDR3=y
+CONFIG_MMC_SUNXI_SLOT_EXTRA=2
+CONFIG_R_I2C_ENABLE=y
+CONFIG_SPL_IMAGE_TYPE_SUNXI_TOC0=y
+# CONFIG_SYS_MALLOC_CLEAR_ON_INIT is not set
+CONFIG_SPL_I2C=y
+# CONFIG_OF_UPSTREAM is not set
+CONFIG_SPL_SYS_I2C_LEGACY=y
+CONFIG_SYS_I2C_MVTWSI=y
+CONFIG_SYS_I2C_SLAVE=0x7f
+CONFIG_SYS_I2C_SPEED=400000
+CONFIG_SUPPORT_EMMC_BOOT=y
+CONFIG_REGULATOR_AXP=y
+CONFIG_AXP717_POWER=y
+CONFIG_AXP_DCDC2_VOLT=920
+CONFIG_AXP_DCDC3_VOLT=1260
+CONFIG_USB_EHCI_HCD=y
+CONFIG_USB_OHCI_HCD=y
-- 
2.56.1

