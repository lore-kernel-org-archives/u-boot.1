Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA98C606A69F
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 18:14:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=0a9YFtGJ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y4eVDYS0
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C849160B59;
	Thu, 10 Dec 2026 18:14:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sKRkjHJKPWN3; Thu, 10 Dec 2026 18:14:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 14CC960B4A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796926444;
	b=GE2dWm2Q+Y8Mz7R8FP7KHkVX2MVPQlOmHj9LsE0FRhvnjGvA6D8jwY0Sw85kcFB5fGbO
	 c71dZtXUBIPzCRYTyK8WMGYqOg/LN4+EB6WN/fXQ/va1hSTFzD7Kn2cX+Touq4gp8xtGM
	 lNblbriMEv+rldkhcL5bYAe1EAqGn2E2oKp2xBpKmSy0LVw6c/M7vbiJUhyMB/GAVFPYb
	 XGCjqqiJfPKC/N9p28k3Obr1VlXQDW5uwMlmdlg54sMyLMr1bo7P32CXkIUKgAwoXv7Wy
	 fKcwbo9Wp5xwju2DW1z8rrHP9C437RCRXB5BvS6Spl3P8/DlIxRd3tRAjU8Qpk+9j2g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796926444;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=o37bHWbAQ+wKB3iAd+PlIO/ZCgWvDCMJqOcnRNJAcXo=;
	b=ogZNwljTj6WEb+uFJO0PfyZe/uwVItqrqwfu6SlOqyhos4rSwPCImf9Y6l6uuB3H7kwA
	 A4tJ+KsipRbTvEx6LP/ZluS4SfX7c7a7cQT3eLIivFEgmcKCGleUW5MEhZV3fDoBPepL6
	 hJvx8TBWfBy+9zwTlW+wsxcsidchhzBufER2Hv7jizWayyZQ2YRzc/Saj2Yj1WA0COSSb
	 gxAgZ5gO9F5lNTi/37WNfFVd8YFXFTd2iGlcbXTPKHh/moNhA2aVRzlqqFDdq5yVtN2+U
	 WQrLAAUAn+LeaBP2+jcIyTEHq698GUspCjAXHAAsRdNd45GmO3Fv+V/13cz7d0mSCpQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796926444;
	bh=o37bHWbAQ+wKB3iAd+PlIO/ZCgWvDCMJqOcnRNJAcXo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=0a9YFtGJkkLOwpo7AYCLmHAZsXfxQXn2eb3BSdxLnawlKxT5Yjnmn8GhK/+oozThm
	 ZHE6z3OMPR6RyiFVYTrubk2M235d5TnQXJGMHD03k0NDlOtcxEUU7qpkOIVLjvDMSV
	 gDrcfLARMYnKHFtUGQKv+pEeJRHqJQ3Kvz7Bbxa8VOgfdMk/27P/39+GEZjK+e1uzp
	 wENAIVNmydfEWmn08ewpV1wxUKvGPYMXLHWUNjVRpcGXlW2qaw1KSag0puDkk6F1CI
	 G03mo/mjO+1XhpnYetUim9Zdr5diptDDmPCUXQHYaJE1fXSIZsedVp2o/dlBTK2Fyp
	 JoPqMN51dyGNg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 14CC960B4A;
	Thu, 10 Dec 2026 18:14:04 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 6514276E
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 18:14:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 56EC24018C
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 18:14:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id O-hKe0do4TEQ for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 18:14:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org BD92F401A1
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::42f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::42f; helo=mail-pf1-x42f.google.com;
 envelope-from=visitorckw@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=y4eVDYS0
Received: from mail-pf1-x42f.google.com (mail-pf1-x42f.google.com
 [IPv6:2607:f8b0:4864:20::42f])
 by smtp2.osuosl.org (Postfix) with ESMTPS id BD92F401A1
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 18:14:01 +0000 (UTC)
Received: by mail-pf1-x42f.google.com with SMTP id
 d2e1a72fcca58-8e0bcaeed37so804459b3a.0
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 10:14:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796926440; x=1797531240;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=o37bHWbAQ+wKB3iAd+PlIO/ZCgWvDCMJqOcnRNJAcXo=;
 b=y4eVDYS0n94NAVsK3TQeFVguM5lTqcoFgv6Iqrt5fru0xR8rm4nMRXhzfncj4nDRDo
 LOyEmlVG6mpfDQC2qGMGaDkuq6Elc6smghutCkJ0bjtLEor4Oh8cyuOzjoWY1HtF761l
 Mhh1rRiBhgTAhD3aBg/u3fIHCi5q+nZ5w1YZQG5UKc4Az8MU7fgyFVak1Un596nNS/3X
 TG1VELGfj7O1P5MPz5iR+KkGREeCeCd1i1U9FlYc8NdJC1H3IZq8+Sy8DCqNKT6SZhoO
 T/XwBQWna1IxxUodpLsuqD7g8Z3xPfe02V3/aimuNJY0TLFAUSk6dfbbn70a4+l46GO/
 ilJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796926440; x=1797531240;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=o37bHWbAQ+wKB3iAd+PlIO/ZCgWvDCMJqOcnRNJAcXo=;
 b=sDNlysX0ICPCPxxQHcQFkw+ISaiwprzPLAsiDPvoHbijjDrKGq0/B2RyAylYzejpBi
 yfsY8mnm7HP2jraPi1y2k4jen+j8YrzUAl97bWg010VOAEXaAXWF2+cngTKAPs1t66fQ
 Rm7qhkJUFbP1VB0TUhqk3lRZnklA003P4FzDRQ1w7VZL+yOmr62ipAVX4dZ6r4uBtL68
 5rd/rJDGhoN/d4QlSGa8WUf2Pvd/w6tK5XlwRDvs9gZ7EU/RFx/wEmhTJ7FSTP1TnAGN
 emGcEIElEd/CvqqrzuNzTKDe6jOHoFAzDcTUROtxVAuyFRngdumnPwamuio9OF0+B3qK
 faRg==
X-Forwarded-Encrypted: i=1;
 AL+hErHLXyO8xY3dvqTSRjICDZUpSfXBNy4DAHg0U78MZ8gqjvMLujCsKgMcXiC814ZIge+wYDuW/vI=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z8M59Wj6eUlTM7+y4MjGODQurxvd9AmJCb/OOb9bhdWtXlEH3Rv
 fk6FTIDzg+xKBxZc2XCf6hGEYBLWIkiW4aSvGhmNBy23HEADOKbPOtkj
X-Gm-Gg: AZFdTZf2+lLQuGxdgglRWKQgVsgGiSySr6GX4+xkkFMki5N9Bcs5HLhXpP1Oi8huGt+
 6deGxSz+C7SqfGABs0zRfvOkpcEGOv4uNoseB0+w03oQ4a73e1+Xs9Abxe3RSGMGCrfkazPNJKy
 H6FneobLkKQe8ZTu6QvPrBJV1yQH0Jwcwk3WgJQuB04YY980pCENIvbdWv7seYGfMhv2IrOsEXp
 rvtTK47dPOnFsKbLhUYxJAbS6Xebp6ht+LXGjru3smz/bS+rdgZ+NJ85PmqSaxvdeQJosCif/bJ
 7CpnqqndhxrWl4vVJ03DbC3edLYokvTV+xwi5u3ui+PE37Rlh6S9WS1TF9miCItbvreJdcfXqMl
 UfpUI89flLdT88v4owsXN3AzKMu/LzmtLeLohP6bhsL1Ij+Y+/nbxOYBmS+nr7DB/mFsGIJqsu2
 MqDE5rejM6rT0v8g1ruq0lshQQ+2sylhKJbPktDhIPNOWsGBtipicEV4pnNQ8aZDJgEDl1CeA2l
 pDvvfx0uD5TXSnkklRnipktvQ3bDQxtTzm7840sBfgBoiH++Gx4NBqq6iaVDTxFY9iaVgbYVK2w
 vvkKTiDI4fpP663ocz9m6VtZcrFbh9JeHKynBwAsvr2zwL+feOxIAm8wU7QdtDCNcroiwOqyXoV
 nBKyZcAE0IAjSFuxHKhm6PoI=
X-Received: by 2002:a05:6a00:1808:b0:8e2:eb33:2653 with SMTP id
 d2e1a72fcca58-8e7c78cf601mr349372b3a.35.1796926440428; 
 Thu, 10 Dec 2026 10:14:00 -0800 (PST)
Received: from visitorckw-work01.c.googlers.com.com
 (55.11.81.34.bc.googleusercontent.com. [34.81.11.55])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e4fcb54a48sm4363619b3a.53.2026.12.10.10.13.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 10:14:00 -0800 (PST)
From: Kuan-Wei Chiu <visitorckw@gmail.com>
To: trini@konsulko.com, bmeng.cn@gmail.com, sjg@chromium.org,
 tuomas.tynkkynen@iki.fi
Cc: marscheng@google.com, jserv@ccns.ncku.edu.tw, eleanor15x@gmail.com,
 u-boot@lists.u-boot-project.org, Kuan-Wei Chiu <visitorckw@gmail.com>
Subject: [PATCH 5/5] configs: Enable virtio-console, virtio-input,
 and virtio-pmem on QEMU
Date: Thu, 10 Dec 2026 18:13:32 +0000
Message-ID: <20261210181332.2899671-6-visitorckw@gmail.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261210181332.2899671-1-visitorckw@gmail.com>
References: <20261210181332.2899671-1-visitorckw@gmail.com>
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Enable CONFIG_VIRTIO_CONSOLE, CONFIG_VIRTIO_INPUT, and CONFIG_VIRTIO_PMEM
in qemu-x86_64_defconfig and qemu_arm64_defconfig.

Signed-off-by: Kuan-Wei Chiu <visitorckw@gmail.com>
---
 configs/qemu-x86_64_defconfig | 3 +++
 configs/qemu_arm64_defconfig  | 3 +++
 2 files changed, 6 insertions(+)

diff --git a/configs/qemu-x86_64_defconfig b/configs/qemu-x86_64_defconfig
index da3e9e7b423..969dcf7644b 100644
--- a/configs/qemu-x86_64_defconfig
+++ b/configs/qemu-x86_64_defconfig
@@ -87,6 +87,9 @@ CONFIG_VIDEO_BOCHS=y
 # CONFIG_VIDEO_VESA is not set
 CONFIG_CONSOLE_SCROLL_LINES=5
 CONFIG_SPL_VIDEO=y
+CONFIG_VIRTIO_CONSOLE=y
+CONFIG_VIRTIO_INPUT=y
+CONFIG_VIRTIO_PMEM=y
 # CONFIG_SPL_USE_TINY_PRINTF is not set
 CONFIG_GENERATE_ACPI_TABLE=y
 CONFIG_CMD_DHRYSTONE=y
diff --git a/configs/qemu_arm64_defconfig b/configs/qemu_arm64_defconfig
index 74b73e21f61..16a93524533 100644
--- a/configs/qemu_arm64_defconfig
+++ b/configs/qemu_arm64_defconfig
@@ -74,6 +74,9 @@ CONFIG_TPM2_MMIO=y
 CONFIG_USB_EHCI_HCD=y
 CONFIG_USB_EHCI_PCI=y
 CONFIG_VIRTIO_9P=y
+CONFIG_VIRTIO_CONSOLE=y
+CONFIG_VIRTIO_INPUT=y
+CONFIG_VIRTIO_PMEM=y
 CONFIG_FS_9P=y
 CONFIG_MBEDTLS_LIB=y
 CONFIG_TPM=y
-- 
2.56.1.987.g2ec0ab4260-goog

