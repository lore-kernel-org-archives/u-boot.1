Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5488606A31D
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 10:11:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=wsiKunqF;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=pOxI2qKJ
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 922A281010;
	Fri, 11 Dec 2026 10:11:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zD6asCvoTFyz; Fri, 11 Dec 2026 10:11:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E081180D49
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796983907;
	b=mEvhsfQYjE5MW+6thqhsboKB3TbgfHDwSem8td00UV+c33pInad0CmhPK025d3ZxytoB
	 /yWEzqE48nveswSTed58V66uvadYvSdm+rTI1FuuvmivxV3vv2pKh4Jo8gr8ImLrAP/sK
	 udzh54DTao7OUymR9oP/uxgJq7iijSSPGphAY+2KhWsAWgdTL88NT0My9bft1c5e90TFU
	 GHR4p3wM6Cos5uuPG/VCsg57U5CvfOLWwkQPTf1UQsyG7Qx5bqIV9gFFB2KOGdvhvf43P
	 f987//qO6DoIP3qyVB3BjafkbAySdc3bnMvhlcwFMAxmYlRTru0z+6vf8rMp4u4mfUw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796983907;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=a3clPi1cl43jlpVtaDPcGsfsNuHB+7ZoWX5UgaSF/bc=;
	b=BkbKv67zIcRUcsfKhYBxJ/Cjo4T3HUZcc8WPHfAfdCW+dxA2pZpaj45jeHtq2LkUY5++
	 6KqbNyYdhWU7JNIzlvEIodUVTRaUZXrngOGEwohCE7SS+d2O5s7yE1DDm75V4T4fEzC94
	 Gr1zZKKefxJZlpM7/kGglm3tVxTk8aGEGltkg5tb6udX1fVn5mLTNq4h+7t9gX2urXtOH
	 U1elJMX02ghj27QuL3dYQSSdzFsFb7hPMd5xLsAxOG084PF/e/e/R7+M1Kv+05siLeLzX
	 QJD7pSH0yvbvJ6T2+mRBsikmHhfL7X+sU0eRcKnRoUUrz1N1ZwSy2+45NclcnmOVjtA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=pOxI2qKJ;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796983907;
	bh=a3clPi1cl43jlpVtaDPcGsfsNuHB+7ZoWX5UgaSF/bc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=wsiKunqFX/RI7FVGCOFejVphcyN4+fonPExBme/riXVusomwqv8QDYruHHbabY407
	 vnzKWhreuFiqhkcjZemyDzHUMmPvsOhNHWXeFlbT/tvo22C4gLdTIo6+sTMiUZ78dw
	 gh+oL37H0/+Dl5rtrxsHEpXow/8s7aU1+4MRc+nqnX7aKT3NmV8s4CLxCXcgMfNjuT
	 DU//FKN0fcIQI4smDzAGd9ENnoyXjiUcejQnHmfKxmM3zD3ysuJM0TnRFUYxDBwSDG
	 S2s/aM5E/NEgDoBmtsbpdxAn/ss2iNCxANZ47u/0VumIN1fHQbq5f9mckMbDgTZjBO
	 sx4CJdT7TwgpA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E081180D49;
	Fri, 11 Dec 2026 10:11:46 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 67C022FF
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 10:11:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 4E60980F19
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 10:11:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Tlm5YiTzvVYk for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 10:11:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 790C88098C
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::329"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::329; helo=mail-wm1-x329.google.com;
 envelope-from=jstephan@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=pOxI2qKJ
Received: from mail-wm1-x329.google.com (mail-wm1-x329.google.com
 [IPv6:2a00:1450:4864:20::329])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 790C88098C
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 10:11:36 +0000 (UTC)
Received: by mail-wm1-x329.google.com with SMTP id
 5b1f17b1804b1-4bb64ef5a14so7277525e9.1
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 02:11:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796983895; x=1797588695;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=a3clPi1cl43jlpVtaDPcGsfsNuHB+7ZoWX5UgaSF/bc=;
 b=pOxI2qKJCYCVqyrucSnZknaEpfYQqBGcg4iRKxyFHP5YYdcE+G5jYa7lgolqKe6K8D
 P7/wNzyDNht1LceRAugi1O50kRzjf1JyQ/Vly9dcWehnj+9TtS4DegklVRL7Al2R9Ach
 Hxmg5wvh2cDabCoES4dfYSrLo2ccXS1VBicCMK41qZ3eCQ4i/118b6KOZKBBxOX2WMM8
 uwReTCOoemORMfkWtjlxpVkZGumuo+dB4plSlAe4jL3JEDInci2SnBSmp+a6+55S3Sxn
 QBLqpFylag9f425GajBynTG0r4jZ6m7Z14Y+LZgEDjhi549UoTrMPYHudDKO2a71ebmQ
 RuSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796983895; x=1797588695;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=a3clPi1cl43jlpVtaDPcGsfsNuHB+7ZoWX5UgaSF/bc=;
 b=B3noiOVOUU3Ks+yPX5GpM1vDd67h7QFIYTDawgafhh6v4DkDQIlBhBhvCWY62W1Qjr
 MKbg8REa1iEtxuLW7VTvXH6VCBixtQdSM7QK/gcp+yAOsbuLJsl8gzqSVHS4CxdbQ3Ns
 9P11IHD76oWLDzTYvC7RMxo+Rb1EwUGkbdQKAw4790XXa6LjhRY92gphHTTMPCgQiwv/
 mbNJ8yVU2kKkbn5wzTY4buU+/Am2toscCgRyxmUmk+3zYf27KHGOUBQc+cOB03UDaF3Z
 XDZyrgS5ZVtnSGPp40UFZrSDHjHPvlHlmKFBjX951o/oPIb6BN9crKyZpeONlCDJzyYj
 FZfQ==
X-Gm-Message-State: APuU4Z9YVkKxMXvB2TgKrg11IBG2oX7YeJdmbZ7RTEYME1uNEp29Qjud
 xeEzfZWrm/qdma2y7Py1d+r/aqn4BptHXuLv2uWqKiorsDlAnzLgLwlAjlTMX7fDRWo=
X-Gm-Gg: AZFdTZfapb7aWciOgRaKFKXI5i+73xtsSnz6phRybxoDSgU/3MJM2ev0ExIDVSttz8s
 BO6qMlTj4hco5UiZao86N7jHDwSaQWY/k8GlFAXk5QiElV7qwtFSHQLWo7bjf1nf84RL8tBOLeJ
 kDB0BxMcyVn2pp5MLmbUKxEdT+YW53/4HXI1g3HEYLFvWCsWeV+W27T+BIJlGY9L+iDac4BciMk
 4ZfWAHrCtY8uhj+dSqHEQLPeTPnkO8UUZfE3oly/xKzhiGcSBB2typZ33Hejvk6g1DM/gGyWUQW
 /yodQNckiuDC+Imov35DICtNVCCxi/HcXjDrE2JtymFx8RNem133NujaQD8ia5V9xanKJ8kZ880
 LyuIKU7tMQXbRAbIjFVeju4LRmfmTKN5Xs51vvDL+EFxA1bIH4DjiRU9BZIVMl46HMv7ZVW0p4a
 LKLFVfI2FlfL2qu+qkFxKu4joOJ4uQ0Q4A5kD5wzqMr/ekRv+GhKz4zGvc2eF+BMggOPbhxe7jK
 oQgRjfZ9JSYX2EniIGt9FZAY6lKDXB65A9KNiScLrKba8CS1XkIvpygQ/jgfULYCkYCwwRF8r57
 dWDEUd+y/sXAazmmzYGf/BhNA0gRv8hNfawHd1g/QrJnSWzrB5LFrIIHxvmPD++QwbKEtIAl64g
 PmRwpqUq8eQZU2k1Mc01o4wWAlvTdXLCY7HXZ02YPPZ04EY06L/QjfvLQs1aBpzir3hSTiWjBrX
 gH7+9LTQX9iigoeZ8q9O0poNaw5lUWHZg=
X-Received: by 2002:a05:600c:5486:b0:4bb:81b2:c801 with SMTP id
 5b1f17b1804b1-4bc27a34021mr38509875e9.20.1796983894897; 
 Fri, 11 Dec 2026 02:11:34 -0800 (PST)
Received: from [192.168.1.100]
 (2a02-8434-7c41-c701-8278-849f-666b-c282.rev.sfr.net.
 [2a02:8434:7c41:c701:8278:849f:666b:c282])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e3f7dc4089sm1268727f8f.42.2026.12.11.02.11.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 02:11:34 -0800 (PST)
From: Julien Stephan <jstephan@baylibre.com>
Date: Fri, 11 Dec 2026 11:11:33 +0100
Subject: [PATCH v3 6/6] configs: spacemit: k3: enable UFS support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-k3-pico-itx-add-ufs-support-v3-6-5623243c47e6@baylibre.com>
References: <20261211-k3-pico-itx-add-ufs-support-v3-0-5623243c47e6@baylibre.com>
In-Reply-To: <20261211-k3-pico-itx-add-ufs-support-v3-0-5623243c47e6@baylibre.com>
To: u-boot@lists.u-boot-project.org, Yao Zi <me@ziyao.cc>
Cc: Lukasz Majewski <lukma@nabladev.com>, Yixun Lan <dlan@kernel.org>, 
 Tom Rini <trini@konsulko.com>, E Shattow <e@freeshell.de>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Bhupesh Sharma <bhupesh.linux@gmail.com>, 
 Neha Malcom Francis <n-francis@ti.com>, 
 Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>, Marek Vasut <marex@nabladev.com>, 
 Michal Simek <michal.simek@amd.com>, Johan Jonker <jbx6244@gmail.com>, 
 Tim Ouyang <tim609@andestech.com>, Leo Liang <leo.liang@sifive.com>, 
 Julien Stephan <jstephan@baylibre.com>, 
 Guillaume La Roque <glaroque@baylibre.com>, 
 Trevor Gamblin <tgamblin@baylibre.com>
X-Mailer: b4 0.16.0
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

Enable SCSI, the UFS core, the SpacemiT K3 UFS host controller driver
and the ufs command, so the Pico-ITX UFS storage can be used.

Reviewed-by: Guillaume La Roque <glaroque@baylibre.com>
Tested-by: Guillaume La Roque <glaroque@baylibre.com>
Tested-by: Trevor Gamblin <tgamblin@baylibre.com>
Signed-off-by: Julien Stephan <jstephan@baylibre.com>
---
 configs/spacemit_k3_defconfig | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/configs/spacemit_k3_defconfig b/configs/spacemit_k3_defconfig
index 9bf582564d0..6b8e80325a1 100644
--- a/configs/spacemit_k3_defconfig
+++ b/configs/spacemit_k3_defconfig
@@ -27,6 +27,7 @@ CONFIG_CMD_TLV_EEPROM=y
 CONFIG_CMD_GPIO=y
 CONFIG_CMD_I2C=y
 CONFIG_CMD_MTD=y
+CONFIG_CMD_UFS=y
 CONFIG_CMD_DNS=y
 CONFIG_CMD_WGET=y
 CONFIG_CMD_PMIC=y
@@ -62,6 +63,7 @@ CONFIG_PMIC_SPACEMIT_P1=y
 CONFIG_DM_REGULATOR=y
 CONFIG_DM_REGULATOR_FIXED=y
 CONFIG_DM_REGULATOR_SPACEMIT_P1=y
+CONFIG_SCSI=y
 CONFIG_DEBUG_UART_NS16550=y
 CONFIG_DEBUG_UART_SHIFT=2
 CONFIG_DEBUG_UART_ANNOUNCE=y
@@ -70,3 +72,5 @@ CONFIG_SYS_NS16550_MEM32=y
 CONFIG_SPI=y
 CONFIG_FSL_QSPI=y
 CONFIG_TIMER_EARLY=y
+CONFIG_UFS=y
+CONFIG_UFS_SPACEMIT=y

-- 
2.56.1

