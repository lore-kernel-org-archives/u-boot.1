Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5273D606A683
	for <u-boot@archiver.kernel.org>; Sat,  5 Dec 2026 10:06:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=MEXOK6aa;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vZMkwN16
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3806D60A41;
	Sat,  5 Dec 2026 10:06:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zX1WYpOYLSWg; Sat,  5 Dec 2026 10:06:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5919560A45
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796465202;
	b=q2IoRe1XTms78G6CGCpxnSHxV/sFhZ+ZAYzY595WfAhrtoyhyF2YBqpTd9aAqlRA4X6r
	 1HgMUioueKLJzawDea5sv330QTecdHTdIgzRsRcgS/Pp8Jflq11CtabIYZ4wuyH2AhK9F
	 dTRSbdEvEnhRW91QMDmW9t6MT/r8960unHB/FUmeWRXsX6KVCLNQQhUZzOhQXQcJfwpHj
	 yKwPP7uzOzbXRMekCkP2BTcTI5/M115hiSB5bt01zHQgWTHtvMTZMxglTTFbBTp9pnMr2
	 UlvEB/2po57TKikq9xKHDMB79aPP52J7k1RtrXUSx5We5iKx+G6p3jlb7FEbayEncDQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796465202;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Comment:Received:Received:
	 Received:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Virus-Scanned:X-Virus-Status:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=Sx1BVn0nuZyNNNUbQbfbIQC5BkYyjKcWecoBkbXwOEs=;
	b=oA87+c58u3299t4k2eaAJa/r7LrYz36Np5y9criSL65YRZ5A9K+8vNzbsYVw5Lc8tiqz
	 9D8EbVSZtf7TsZejDFh0AfQpJYm+JxR75Vu2xIiCndY4TyGU8xlq1U+t4mPDzRN9AaqCx
	 4gEI0H0hDxbSpHVtGIaB8emKTdMQFSl5CSeBfOm9np33Y8SFZV2ACC4L3FBWRb9yLVRQd
	 q9oqG440L97YQ1YNYKs4Csb5k5bE3YgSVJhY+S3s4y6ZcQWj26L+lpcVCtjw9k/WRlF3Z
	 QxoLgVYhZ4rnpIEsEsnTRObC2GSLMyB63hE+1JuZ/8upZCpU17QQIJ2Qdu1DQ2UOmdw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	spf=fail smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vZMkwN16;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796465202;
	bh=Sx1BVn0nuZyNNNUbQbfbIQC5BkYyjKcWecoBkbXwOEs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=MEXOK6aaO//FWl/bIqMBfXBCUEajcNW6DvsHU8gyH7LPJmt5qg4lWlsD7HW+LC03P
	 FJoSRJHXqa0fO/ZMBHUx80d0lJXElEQr7p2V+Q59ovk/KEUNeau/+DziNYboubUE9G
	 Wk2fzAAyTkSLRzCtWwsLIRAxhvE3P+Xo5rWnwOC/NoYfzYywD8q/sggdIQxQbB83uv
	 DA0KNl5LqBX2zoQwMe3CFJxrq3+ivmFuXntk6Ql4kZvG9JFN1i6/FfPhvh9GLZ/blH
	 cjTYi1VQ6q+v/9l2B4AIpgQmWpoUOMh1b3gFUHmaSIehd9BSPWw20tvBa4QHmvVjrP
	 z5iV+Zl+n26uA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5919560A45;
	Sat,  5 Dec 2026 10:06:42 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 55C802C7
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 10:06:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 39F366067B
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 10:06:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XIewx59oPato for <u-boot@lists.u-boot-project.org>;
 Sat,  5 Dec 2026 10:06:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2FBEE60677
Authentication-Results: smtp3.osuosl.org; arc=none
 smtp.remote-ip="2a01:238:438b:c500:173d:9f52:ddab:ee01"
X-Comment: SPF check N/A for local connections -
 client-ip=2a01:238:438b:c500:173d:9f52:ddab:ee01; helo=phobos.denx.de;
 envelope-from=clamor95@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org; spf=fail smtp.mailfrom=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=vZMkwN16
Received: from phobos.denx.de (phobos.denx.de
 [IPv6:2a01:238:438b:c500:173d:9f52:ddab:ee01])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 2FBEE60677
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 10:06:31 +0000 (UTC)
Received: by phobos.denx.de (Postfix, from userid 109)
 id 81A13847EC; Sat,  5 Dec 2026 11:06:29 +0100 (CET)
Received: from mail-ej1-x630.google.com (mail-ej1-x630.google.com
 [IPv6:2a00:1450:4864:20::630])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits))
 (No client certificate requested)
 by phobos.denx.de (Postfix) with ESMTPS id A8B57846F7
 for <u-boot@lists.denx.de>; Sat,  5 Dec 2026 11:06:22 +0100 (CET)
Authentication-Results: phobos.denx.de;
 dmarc=fail (p=none dis=none) header.from=gmail.com
Authentication-Results: phobos.denx.de;
 spf=pass smtp.mailfrom=clamor95@gmail.com
Received: by mail-ej1-x630.google.com with SMTP id
 a640c23a62f3a-c5235be7be9so270274666b.2
 for <u-boot@lists.denx.de>; Sat, 05 Dec 2026 02:06:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796465182; x=1797069982; darn=lists.denx.de;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Sx1BVn0nuZyNNNUbQbfbIQC5BkYyjKcWecoBkbXwOEs=;
 b=vZMkwN16OcfL0G3GzVOMKdE+RSsU2J5mATGkRvo3TcctowDPotiACFFnerHTZ0cBce
 g6uFy06UxuG9Lii91gtLrQXYB+uB/BJHOz3HWZWRPfwMyvhOJZ6wwNSF/PSy+4rq0apO
 E5LFmgmj6EJpVgqIfHfyIgqaFNnGLyO4dIantLNugqutLF3gFbMCRKirZeEPgMM1ltIW
 dr8YCAyzV3M5j08Xnch3+5hLHNMZ9ptf21KvLbmvRc2eIuip511FzWZrupT+9qYn/O5P
 kQiaQT7gtOcXLS/rLrToFcrufuKXjAPY+GjhgisbjD664ecZgMP1pF9TdCea2Sqlh608
 qz3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796465182; x=1797069982;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Sx1BVn0nuZyNNNUbQbfbIQC5BkYyjKcWecoBkbXwOEs=;
 b=KLMyOIKJA2pPZ/ad5j2AtbzKqlT7/ccFuyeMtBUPeVPpc2F8tlzo5NRiPWdAPhhm+0
 vDmNxIojV1K0UVEwhFcgbieZEcIlQildc6xJ7eqwfXNqhvHmFdKEa6T/71pum8LSpL87
 DoYkper/8PpD2Q/vjOapVawBDNCg6ooByc6WpQ9HIrbBnk5DJKhCueNgI7wUg1pOQjOI
 dsB9EyccpGcjjpTflM58J4zoWq5Fb7j+cqtEeKR/WsT3prGZ1Yye6CzcBEo5EGAAyJkH
 0T7QTrmVbOVFrSFt9M7dA4ZsYBCeOY4J1rB0c+lLJXdKZUyZ9axPQZCiFpkWlDD712cd
 wZRQ==
X-Gm-Message-State: APuU4Z8A6cHXlxNSnRpbckiPsxowWsLChnTgfbHpz70+drVZPrscxTSy
 2m13+h3ur+xhdAmDzQSOHxHEffyhHQ/bqyOTCpflEayLjzrwWdRXa7a9
X-Gm-Gg: AZFdTZcyRoZQD0fE6HcUuhhd3ReiN65jl6547cYMHOwXcuLtp0xylCs3rc0lWS9BoxR
 oh7RxSZfNVBH1j6lbT2bYjwKszPVxUQTtEPnxl8GXrRCKlk5V7SkemvZmhEiIH/oC57P4s65ZVV
 QDWNioPAMzFaV1PQ0ERw+xykkEKmMi5zkREg3+oauvX9jwzIf5BqMp4UFt+a8bbxSrK/e4X6BVB
 zYzWz94k+tLABYsleWD0LqC6+LMktY6pgz7TqAKzA//7Rqia5XZOudg1SXCAeKg2kNl10zZ1mIm
 oPre55A0BWHcwVAsnBk9UhRsvuD0kwP89AzXeE0P61pzE8M0D+VLquh0hIBfsv64papMSxPjln0
 +CBaq39wj1VNhR3lK7sel0Y7othB27iQcoQ8fUtVsgIn98DNtz9oQxmPRwN7SiYNAdd3Y1Klg4T
 50DvTlesp7xyaRQTsBd8u8o5DezKZPjU4f3JztODhh1mikqjWuU6Hf/TPrE/QI+B5BUUXaTZ9Vt
 oKiLB2aGzNAiyvHMvxBPZsdO+akRc8rje+RQ/2IBwxliYBs0MVdFssGIQDKS8+kE55AvEpZnxd0
 mKCwqRv8OhIiHiExpiMFfgweKQe9MAlJEubD1mQVZjQqpL2p5rwqHZBErRmZziFa64/nHrsKPvt
 uyHd2nM+1PA==
X-Received: by 2002:a17:907:1b21:b0:c50:5545:b66f with SMTP id
 a640c23a62f3a-c52624b80b2mr349327666b.23.1796465182115; 
 Sat, 05 Dec 2026 02:06:22 -0800 (PST)
Received: from xeon ([188.163.112.54]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c525b64dd0dsm231759366b.83.2026.12.05.02.06.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 02:06:21 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Svyatoslav Ryhel <clamor95@gmail.com>, Thierry Reding <treding@nvidia.com>,
 Tom Rini <trini@konsulko.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 =?UTF-8?q?Jonas=20Schw=C3=B6bel?= <jonasschwoebel@yahoo.de>,
 Ion Agorria <ion@agorria.com>, Peter Geis <pgwipeout@gmail.com>,
 Mattijs Korpershoek <mkorpershoek@kernel.org>,
 Guillaume La Roque <glaroque@baylibre.com>
Cc: u-boot@lists.denx.de
Subject: [PATCH v2 7/9] ARM: tegra: n1: Add bsev node
Date: Sat,  5 Dec 2026 12:05:43 +0200
Message-ID: <20261205100545.106967-8-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205100545.106967-1-clamor95@gmail.com>
References: <20261205100545.106967-1-clamor95@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Virus-Scanned: clamav-milter 0.103.8 at phobos.denx.de
X-Virus-Status: Clean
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_FAIL,SPF_HELO_NONE,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ion Agorria <ion@agorria.com>

Now that we can handle flashing on these devices enable it for AES engine
support. This is specially important for samsung-bose as it is production
device.

Signed-off-by: Ion Agorria <ion@agorria.com>
Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 arch/arm/dts/tegra20-samsung-n1-common.dtsi | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/arm/dts/tegra20-samsung-n1-common.dtsi b/arch/arm/dts/tegra20-samsung-n1-common.dtsi
index b82e6464248..4e97dac113e 100644
--- a/arch/arm/dts/tegra20-samsung-n1-common.dtsi
+++ b/arch/arm/dts/tegra20-samsung-n1-common.dtsi
@@ -25,6 +25,10 @@
 		reg = <0x00000000 0x40000000>; /* 1 GB */
 	};
 
+	bsev@6001b000 {
+		status = "okay";
+	};
+
 	pinmux@70000014 {
 		pinctrl-names = "default";
 		pinctrl-0 = <&state_default>;
-- 
2.53.0

