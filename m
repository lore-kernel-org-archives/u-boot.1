Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 707B2606A31C
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 07:17:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=m29OhsGU;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=KsZ/1sUm
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4D30760697;
	Mon, 30 Nov 2026 07:17:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sE66q86qlPof; Mon, 30 Nov 2026 07:17:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 023A16068C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796023068;
	b=DFqMlDJ80ihiXZy5tGZxMKrx46+/IN1mknJMEnlcbA2jnDNTxEqEb/z1/Cov+dmtf9rO
	 hFzt+31BPyXfdcbt3by5GBAE/10H+RRlLRygte5KEkNeq5+xEEZ5M1CYEU5Cg6QoyEOyW
	 mvlR8sMZcjagVLXF4n0gLzLXEOtVvLoRWGPBVyOYSiYQyJaRg1/h2VqB75WO9eTqgk4/A
	 WXxTHUvwKMK9RW2Wq9eE1mvorFZbYq3DnSTJdUz3OMRJ9G2wpBNusj+LrGzXnWfDMTbph
	 H9HGfS0DuwdvvMWxVUeA3i+MHFhbISR6cYlkU5IdZI0bp07VFT6hTYy6HzuNdtq7rUA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796023068;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:X-QQ-mid:Message-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=yDG9LxymSNqk9KYFC5NYIU+i9vuO46d3GhzRIYR/QVI=;
	b=mrDbBKEfwQKIyN5RrDrNg0h8pyx3AKLG7h4Qr5kSpj/Wq4vdm9EdvCXXfDqVnsco4P2M
	 q8P55m34d0UNcNIROqB9T2wodgntcml84hdG/FqMbRrFqfDj8td0vdzliafmRFtwIoFRM
	 yRLE6OSQs8UO/ZpD+iiZ6qSPXz+Z/pvhDjCZsULGptyGP5/RIkvapQLuQpfkOXw2+c8Vi
	 gxHOYXkKoshSN58nbnli2438AUuSF8XF9MVyd8K6sxiwav2Ezg35s2dW9BaMK487y5INb
	 G0aytsU/F2TJWrF+slMhtSDkN90qeebXCGJ0iGdqcQJAy7AG0KPo3V5bhcNpDKgKazw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b="KsZ/1sUm";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796023068;
	bh=yDG9LxymSNqk9KYFC5NYIU+i9vuO46d3GhzRIYR/QVI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=m29OhsGUcQyuKmaQ4YlZnmMlBoKc1+fghIOg11Lxgw5UESpZQi5PTrJOV1F+F5Tt0
	 Gn27hfzB3qzBEEZZyVdruHqqO/jgCAmR/2z/twNZvC34NDOmxkMilrC3aUOSn3mwro
	 eGcMFFT0xfJMYt4HuQQcJQ1vIumsD0cfXWR4d/BoO1IUA4/Pt33NxNgkx+K5kX/xo6
	 m0BGDbbkHIYbGxFvmjCBtV2wKB9M7Wp1jWr2Idq0EumiGX2CWQetwtpqSzim0sr1mf
	 BnV3XJeTJH5gLGIiSVdA5s1+aubKQnwLCPcq2NGENSNCcqR291yuX3bDGgTHoik+ww
	 yqlmBwoy3YtlQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 023A16068C;
	Mon, 30 Nov 2026 07:17:48 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 279F5472
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 07:15:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 1958660612
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 07:15:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8MuWVlma3y8B for <u-boot@lists.u-boot-project.org>;
 Sun, 29 Nov 2026 07:15:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 79E5E60611
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=162.62.57.252
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=162.62.57.252;
 helo=out162-62-57-252.mail.qq.com; envelope-from=daabu@qq.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256
 header.s=s201512 header.b=KsZ/1sUm
Received: from out162-62-57-252.mail.qq.com (out162-62-57-252.mail.qq.com
 [162.62.57.252])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 79E5E60611
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 07:15:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1795936507; bh=yDG9LxymSNqk9KYFC5NYIU+i9vuO46d3GhzRIYR/QVI=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=KsZ/1sUmybmkvC8axobYssUEuPEt1L5xZ6MzqU30mp7N7+4nhl+DkYlqegpt2wCv7
 nH4GsO6G15gosjQBGsuytOJ0tsQOUhDqSARh+GJF+fuIYWteaf2GRhrd12/+KGdYwt
 lAfMkO11wyzIt3CS5r14gagz3SyHbsc967l2DNcs=
Received: from radxa-dragon-q8b.lan ([2409:8a7c:822e:e151:387e:72f8:fd6d:7686])
 by newxmesmtplogicsvrszb51-0.qq.com (NewEsmtp) with SMTP
 id 373138CF; Sun, 29 Nov 2026 15:13:51 +0800
X-QQ-mid: xmsmtpt1795936436thle9h7gq
Message-ID: <tencent_D7C70616B2494D54C14D13D4AC868C5B4908@qq.com>
X-QQ-XMAILINFO: Npv5yIQT4nxMyIpsZyu1VH30fmL0WMxBTadcxt98+oDI2lyU5Ckr2xRXTTeQda
 b4rTntlJ30e16SLBvY6Zh3aOy6TZIsSn7fypamgCm6W7P1+Vr+KAKNSQCFcxuh002iwG2ismULXt
 bYttZ8dy6RfjqG9oNDnFCBe1YorQdC6I0UniOECTtJgQQdjGwnWNDGuvaJhAsO5oxtP3bcDRMxWg
 VcB3iHa+hBOcSSCYXGUwKJz5AeBt10zDpjGq+v31EMnPCM8J4YEeSVA7QOWqFwQWRWKe/7w4b0Je
 1exKlGl5EhliNFCrNVEnWc064vI91uYANgP1jRiVtjGYVpW3yRBb+wfRPwhsQgphPMCPZOU9apCu
 zn6kThbAqbIg8BgrdhWWEcZrXPOAlIwXXiHzdsUb16NOFo6MflYW4hQivGYBQdl4oj/pdiWGbgkV
 xC1EfzoyVQCCe/JXsVuFhMwkUK+KuWf1lz+eebnFc71KJhRv5WEoZDw8GHSIJ6zIOYHQjJXT86OH
 VUPcfmOpb4zvea5JMahjizgwSftdN0+WF+HadqCU0qArhVdP77Mrw+hlYwqrycMRVAnRVrzEm/iA
 OuZhYzamm1kZPjXfPXn+iZkA1K8L5dhIoO0Nfhzwgfmfl8y9nKRp7BSFytMHv01coFEFKFekiRbn
 oEjPtrNfTArQVLiDwYGBVuCxPtLzbXf+79bHP5xfyQ4atiGXtcCe4XlOlFzgg1f5g/0QadV9EyUk
 2IQnk1NO3zVOVldtpxJKg9I910dwh8vx8deeuboYyHUCS0OwToqcKAv3LkLW/BtlAdyQ5sDUls61
 4+90qE8LaZxxoOa7R8qbWXIdrABmoKH4bpG+tCE8/mZYWwxktafQ5bmB/6Jwf7Mg8KIXaCgCSCRg
 kSEScq6lobE/qihcx/9d2+tpkR4+5HNRIy7ZQ7r+DrvuVZ5ZuQRkq972Crw0xQBzPH/bI/25oEnD
 ZrUKJHhrTXVS4tNAAJGp7zzEPbP+MG2fb8CslfcZxKWYnHIGT5WD+iOjqv/JqJ84JGSw9OEs5s8U
 8ATR6cPulBHjC/aTEF3DzHcRee1EJ5CuhA6mpl7Q==
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
From: Abduwaris Nurmemet <daabu@qq.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Quentin Schulz <u-boot@0leil.net>, Kever Yang <kever.yang@rock-chips.com>,
 Simon Glass <sjg@chromium.org>,
 Chiyuki Akatsuki <thesnowfield@sakurapi.org>
Subject: [PATCH 2/2] arm: dts: rockchip: add
 rk3308-sakurapi-rk3308b-u-boot.dtsi
Date: Sun, 29 Nov 2026 15:13:50 +0800
X-OQ-MSGID: <20261129071350.4839-3-daabu@qq.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261129071350.4839-1-daabu@qq.com>
References: <20261129071350.4839-1-daabu@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 30 Nov 2026 07:17:35 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,HELO_STATIC_HOST,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chiyuki Akatsuki <thesnowfield@sakurapi.org>

The board uses UART2 as its debug console. Mark it bootph-all and
provide the 24 MHz input clock so SPL and pre-relocation U-Boot can
use it, matching the debug UART setup in the defconfig.

Originally written for U-Boot v2025.04; refreshed for v2026.10 by
Abduwaris Nurmemet (u-boot,dm-pre-reloc was replaced by bootph-all).

Signed-off-by: Chiyuki Akatsuki <thesnowfield@sakurapi.org>
Signed-off-by: Abduwaris Nurmemet <daabu@qq.com>
---
 arch/arm/dts/rk3308-sakurapi-rk3308b-u-boot.dtsi | 12 ++++++++++++
 1 file changed, 12 insertions(+)
 create mode 100644 arch/arm/dts/rk3308-sakurapi-rk3308b-u-boot.dtsi

diff --git a/arch/arm/dts/rk3308-sakurapi-rk3308b-u-boot.dtsi b/arch/arm/dts/rk3308-sakurapi-rk3308b-u-boot.dtsi
new file mode 100644
index 0000000..9850388
--- /dev/null
+++ b/arch/arm/dts/rk3308-sakurapi-rk3308b-u-boot.dtsi
@@ -0,0 +1,12 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * (C) Copyright 2018-2019 Rockchip Electronics Co., Ltd
+ * (C) Copyright 2024 Chiyuki Akatsuki
+ */
+#include "rk3308-u-boot.dtsi"
+
+&uart2 {
+	bootph-all;
+	clock-frequency = <24000000>;
+	status = "okay";
+};
-- 
2.47.3

