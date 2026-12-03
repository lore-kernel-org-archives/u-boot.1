Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92149606A322
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 23:27:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=VCQP1DdY;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=efblwMMv
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6CDE6865E7;
	Thu,  3 Dec 2026 23:27:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QpaBjOlb-aWj; Thu,  3 Dec 2026 23:27:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A69C986588
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796340432;
	b=gJOdUaBl0o1anYkn6EULo1xMUP7ltrbTRoKlKRWZS2WxMsovDUqjJFUL3TfAzMjWKVYK
	 ZBZ0/g6N9ODvx9i2jt43iin7zOeUkEtZ9B8M5txVkLH5kMv1U8+QgrKIA1+SV0oiM1TIG
	 ihRtsjfANCODdv4O/tSzR//G6/OtJjhfzJHOmZnlnZa019kz6dBZS6gc0XTLgm1y/Em82
	 WYlBPXUxTSYrNYSex8kBGWagiwb26tOrAvqOWwngH/k2X6DVxO/Rtlxb8p/OnMRp77vQu
	 r+kxo7PBt+mpnld+lm4XtKIzQXP/98bPDsnRFXv20CvoHyBySRXSM83nFR50TxeZY/g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796340432;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=xR1FjJ+tKVJJl8OVTReiAWY/pE1amNvyj/cZnE426Ds=;
	b=Zh9oLY6zpaSnld00ntN3s6QrRAhuZn0+ewqlpa10AzWKgD0um2JaEGDvqjzNh+9BfiPF
	 zcbvk6vbaU6oVdpCY0d1XZHczrMXrwAdfDWtvoMNq27zFKUR9P3MDV1NtZyqkscMmlI7C
	 cPvGx0iypPqtw1FgE5OJmR/+WB90CCohDyQIzmv8QJGzORzkEec1TV9A/4v8gGfocgzzZ
	 2ifxZ3BLq/ukBAS6I0gt7MzgpqaDCtkPCB5HE9jTMmKLIiQe1PtbYMmdHZ83cE7kbYPHY
	 fDhMFeVGPibg5xyciB+tlgcO+k8G53NjaifC+c2QsUyITF/v9v75KpBA2CzTPR01BbA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796340432;
	bh=xR1FjJ+tKVJJl8OVTReiAWY/pE1amNvyj/cZnE426Ds=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=VCQP1DdYRWpu589uctxmJ1bLxXo/Yz+zMBLgkJXNHN8jMbJ12I3KAeTyNGdhKKqEy
	 f6jBrbp+siH736gnkW8SI2UgvnjatJqxZcu4vdVfACYpuX44/8g5yQw3EhVdl9LYxT
	 A5NPnpXTMWoRdXHHFuec5z3bxoOc8ResbnRWz5wY4btQQBlpk+o+Bi0Eg/25tFnV8y
	 JoqV0iOdn1kwZ4F2TQ4a14hhD3I4Misdd2Net2BSfUdugFeLcFDI+8QrQPb7hzUuVU
	 WXbQQe1NuBppMewxrJmHD4XkYRIa3fvYdq+r9ky3AyxfcjJS178xEJTieC6OMHYrYL
	 l20B7SV9/OdnQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A69C986588;
	Thu,  3 Dec 2026 23:27:12 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 69599325
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 23:27:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 4FEE140107
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 23:27:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6woJggez6QKQ for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 23:27:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 8369D400E3
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::32e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::32e; helo=mail-ot1-x32e.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=efblwMMv
Received: from mail-ot1-x32e.google.com (mail-ot1-x32e.google.com
 [IPv6:2607:f8b0:4864:20::32e])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 8369D400E3
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 23:27:03 +0000 (UTC)
Received: by mail-ot1-x32e.google.com with SMTP id
 46e09a7af769-8253bc5a613so278201a34.0
 for <u-boot@lists.u-boot-project.org>; Thu, 03 Dec 2026 15:27:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796340423; x=1796945223;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=xR1FjJ+tKVJJl8OVTReiAWY/pE1amNvyj/cZnE426Ds=;
 b=efblwMMvCjJvKynIzNJCSJmjnYeErumOb8WytWgsiJYAjAvUJ9Gy1HNV6fYc5L6Hfg
 9bdegRCkZ3dSn1kas1mm2ubc+hBc7BJhvJ81EJMW+JReiWY+yu3a+/iHD6DzVte26dku
 MK5JO/I3yJ5zUt8vvF2W7Vtlg/gMwiibCVbyoOIQrbW0uPDbY0gfCLLjGhyNFzsF2ZLc
 4UenSxM8MNJulIFUOzIQvu4Nqnx2n1jda+ewl88SUbdNF0zwJG/+V+N+hkPVYLxCqCdl
 ZBNlwFJHda3AAEEq4UwOBK4lDh9ahSIW8Uyw8bKHPXhYvxdVdGwVqwVDaI8yScQ/C2r+
 eX7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796340423; x=1796945223;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=xR1FjJ+tKVJJl8OVTReiAWY/pE1amNvyj/cZnE426Ds=;
 b=Qpfx/m3ojuWnG8FPqTZxzKxZdNqcDxN+65eSLn9KVeLFfqXyDDwr8eck6wN/vrSNe7
 Hy1KKMqVgj7uWdQZZns0rlpkvOeID3QrE1GBhQrH8Ba2rapClw89Cw9xrdDBvqjXBqtt
 jT3MvyRxRWoWQ9uVN1PtpCH9QeoszF6JtznmdFPNaHuYqNI8AlwQh8OhA/PIcrs1AS+S
 CPjcZ0HnjqhazpnRhL16KeyZF9J8wKt+ufJvk+DVtfawCDwVjErKomQsFzFWZt4u+Ke/
 T2QneOXIPUBJ2ANVnx4oeWB03v5llcWBKFeOnL2AZlIw0GA57swugwQWswl/dm/7ve/O
 TDcA==
X-Gm-Message-State: APuU4Z8SxK8E69NYzhjspBbFRHDYIIxBhF2fgKHfaa6ZzQUH31TzvnLO
 JWEVeOHxVFxP9mUsRh4kVnNSIEDZwt/zwtiHTZthSp6JyWj5EUyCtHTivKkD+QgjfQw=
X-Gm-Gg: AZFdTZdozk1kKHpLKjoAaRjpdhFxdZYR6VxsUCeLpNFQlKYz99nGsTa77SWJIdG15Cc
 KIYrgG/GfavXSo7GS8VlC/Xp4TwM6Lk66+mcQ6r4Zq/Bf1KqzlPYQ1D+1Dmy2HkRW+9p0EM0vRS
 JGUGgRbDVDs9ZRwfzsJJQww0yIWVomcRZ0sSb5F6bNFA9n6+w1WZFhkZW2+A09EIStdsLTamJog
 7Qo0u0apSbfDoWA/1Yli4CWZuSQZdKxyWENDLKN61A/z68afZv8dvTFKalW1IS3PTImWCVZtI4l
 Xo3PNbH0WcBONdL/dKVzOJdeWZctMa2BEv/sSd2IQiNueVLSkHJI57vjrUD5crqMGnfp9wLslNt
 kaohovgtbZ+EusCzhV0dMVRK0Cbpep3UQPjWbeTEqZ6EnTkkF6YvJccEg7wd7l0ufpzBJNnItdZ
 T60gmNc15QnxoeyQfAffXlSILsYOPEA+NZ6EjUG+W0KQ2uE6adpZ3zXbc6Wbi2hOvrgAYBlg0Ml
 oAskvd3XQjio97D/+5wGb7zkjbQ29fgmAFVM1brqpqPIL+ErSNlRNCFnfsHa8RpPY9LAjOPu9RP
 GMMqGl67JT3JNtPgLZeTEzgWf9cC9KDl1d08K9pBWGRfHm8Q0fQFLh0=
X-Received: by 2002:a05:6830:44a3:b0:862:aca4:1158 with SMTP id
 46e09a7af769-863f89ba5c5mr397245a34.22.1796340422989; 
 Thu, 03 Dec 2026 15:27:02 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:75a4:5ec2:6b52:a2b7])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-863f815f267sm483765a34.2.2026.12.03.15.27.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 15:27:01 -0800 (PST)
From: David Lechner <dlechner@baylibre.com>
Date: Thu, 03 Dec 2026 17:26:06 -0600
Subject: [PATCH v2 5/7] configs: mediatek: list the Genio 520 EVK
 devicetree for Genio 720
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-mtk-genio-one-defconfig-per-soc-v2-5-b172a2eab274@baylibre.com>
References: <20261203-mtk-genio-one-defconfig-per-soc-v2-0-b172a2eab274@baylibre.com>
In-Reply-To: <20261203-mtk-genio-one-defconfig-per-soc-v2-0-b172a2eab274@baylibre.com>
To: Tom Rini <trini@konsulko.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Ryder Lee <ryder.lee@mediatek.com>, Weijie Gao <weijie.gao@mediatek.com>, 
 Chunfeng Yun <chunfeng.yun@mediatek.com>, 
 Igor Belwon <igor.belwon@mentallysanemainliners.org>, 
 Julien Stephan <jstephan@baylibre.com>, 
 GSS_MTK_Uboot_upstream <GSS_MTK_Uboot_upstream@mediatek.com>, 
 Macpaul Lin <macpaul.lin@mediatek.com>, 
 Julien Masson <jmasson@baylibre.com>
Cc: u-boot@lists.u-boot-project.org, David Lechner <dlechner@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1217; i=dlechner@baylibre.com; 
 h=from:subject:message-id;
 bh=2JdZdbM1ROmPMaxrXAl0J1g48bysWFo30mjMqGx++tU=; 
 b=owEBhAF7/pANAwAKAcLMIAH/AY/AAcsmYgBrEfqq+rHsIIsm3L6vY7ulB7QP8ssut8Pq70Vt2
 Bd/zY8Ceg6JAUoEAAEKADQWIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCaxH6qhYcZGxlY2huZXJA
 YmF5bGlicmUuY29tAAoJEMLMIAH/AY/AJPwH/2OmWsqgDtvCoi718Cw8BD+aoCnqAabQ18RWBwt
 YE+HAh21jpR9uDbzVjT/7fvAccKox7FN1XjIY7D8vC9GmeRWX22cbDegTTSXXTaSlJLVJyhP8Zs
 gsI1SRvWtTeLz+62N1cAAKVxdoAPC3WIcTlmq0zx4bPSYXT6NgaPxOe+GCrt0IK8xfiyQAqd7MH
 xdaHSyRVUPU7F2L8J3GytkOGzx47uRyxQVQ7iti3RpDd7sBG94qKqUiIxAgJVvuZNuR7CS7/vo5
 k4YINJ1BXrrvM1wmP7ssPd6CNxPIZlV4Qb8SBpvCZfOwEYJzjcQj6wn7vB02CI5LVmgOh5shKsy
 fcc0=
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the Genio 520 EVK devicetree to CONFIG_OF_LIST in the Genio 720 EVK
defconfig.

Both boards share mt8371-genio-common.dtsi and can use one U-Boot
configuration, with the board selected by DEVICE_TREE=. The local
devicetrees are all built already, so this does not change which
devicetrees are built, but it records which boards the defconfig serves,
as the Genio 700 EVK defconfig does for the Genio 510. It will also be
needed once these boards switch to OF_UPSTREAM, which only builds the
devicetrees named in DEFAULT_DEVICE_TREE and OF_LIST. The -ufs and -edp
devicetrees are these boards with overlays applied, so they are not
listed separately.

Signed-off-by: David Lechner <dlechner@baylibre.com>
---
 configs/mt8391_genio_720_evk_defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/configs/mt8391_genio_720_evk_defconfig b/configs/mt8391_genio_720_evk_defconfig
index d1ca4f3731a..e22e8c700bf 100644
--- a/configs/mt8391_genio_720_evk_defconfig
+++ b/configs/mt8391_genio_720_evk_defconfig
@@ -1,3 +1,4 @@
 #include <configs/mt8189.config>
 
 CONFIG_DEFAULT_DEVICE_TREE="mt8391-genio-720-evk"
+CONFIG_OF_LIST="mt8391-genio-720-evk mt8371-genio-520-evk"

-- 
2.53.0

