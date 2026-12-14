Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51F3D606A334
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 10:56:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=JSOHhHJi;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u3mKvA4R
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3117640708;
	Mon, 14 Dec 2026 10:56:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4nGAHopvQ4TY; Mon, 14 Dec 2026 10:55:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 83BD340744
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797245759;
	b=X4s5r4rRkmAFnWZoLshn9UHw6FjJ3aGF1vf+QsX5CY1pDiJcsC20GCSdG08pgFSMp1b9
	 8IhW0dwfmAUdBbW1OmzobAtEYvGu/X5jN1BpD9MGwGVfkA8NIYfv6PERrYBAcn22mi5Zr
	 D04o4RcKUYUdudA2QzuytkdKJF2hg8C6YomIukLCxuQu+pd7mKdhV29DI1VugTnouL634
	 Mx/SB7AG4miM+q1iP4l2lPN+Kda2k+vh5An+VFuppAl+kYacuP9JZqOfqdc7pNxVVqrR8
	 hbMjkTr69MQWhZCjs3GaUxGtJoT78fDG0LTR1S6b4gC1qLIC323ebLsez77lFtcl7YA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797245759;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=hluJhgmmpZGlVidW6M33zDkDHFNk7hLNwgRtkCguyjc=;
	b=nhnN+2vwXGIsor/ewpQH20GAw+P3aiydJJqiCqUYt74scgilDkdAwFEu6niNERsDSjES
	 olJ0EGvGZzU0CykVmpiLuu0v6qHOxaBdI7GGju1efMx+vOGYMEctHkTCnBv2OyU2NeKE/
	 M2CBF6VI2cpIsvtxzr0jVnQzdO/ifLR3axAZ1sAhQSKW9mR+IFQcnteOuzeRqdQZD4NKE
	 XHSY3wkgtJluZ/6X5bsJZrm0w72cpEoZpyIM7SiS/GsKg+uShzteBYEQTWQxS+/1xM68Y
	 kVjr+ph+2bRDjmIBhYqjIboc/zjS+PZ1jkWdhauXz23C5kDPLZQhBzG3wmzPgnCFhBQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797245759;
	bh=hluJhgmmpZGlVidW6M33zDkDHFNk7hLNwgRtkCguyjc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=JSOHhHJikz5Eli+2hwucAMsL2rbvJzjD1AquxQHy9VkjmZhcD4PJnGDMmoCQUUvEa
	 OFo9AohhI5z4EkdMQRlaMbKHGtR196GPqvjCSkH7RjP9Oczq0UeMlWPxhBWJhc/kjV
	 bac95QeD3/sJn8KGpFs9tzFKIu5DZvB41jfjxI6prs8qKGFpRc7buliwr/CTSYxn9p
	 BwnaUMO8IJksmOp7IyvLTi5LDg/oWkYuGhzM1a1CIkTWjfMQJMbBs0GqFoS0JhGzrz
	 IP1s7GX3N43AMLwrJgdhUb2sstvB4bcYq8NREsY0KJDejrOdiORDzW5cOmU5LA6Tts
	 9H1JjjoGC6a9Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 83BD340744;
	Mon, 14 Dec 2026 10:55:59 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 7BB4A111
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 10:55:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 60D8140207
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 10:55:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eAt-J3h3mFaA for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 10:55:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 74CD3401D5
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::330"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::330; helo=mail-wm1-x330.google.com;
 envelope-from=mehmet.fide@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=u3mKvA4R
Received: from mail-wm1-x330.google.com (mail-wm1-x330.google.com
 [IPv6:2a00:1450:4864:20::330])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 74CD3401D5
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 10:55:52 +0000 (UTC)
Received: by mail-wm1-x330.google.com with SMTP id
 5b1f17b1804b1-4a35a60499eso25698005e9.0
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 02:55:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797245750; x=1797850550;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=hluJhgmmpZGlVidW6M33zDkDHFNk7hLNwgRtkCguyjc=;
 b=u3mKvA4RDo9a5NoPpavyiGkDN2b7wPu9Pj5ZQ3RWsmAI1FuE1hn0aT4b3OP8MYMNz8
 wD3s2M90jlnKSlJiOrSuTQcXTbehoIflSM3557gz8hJspcF5t8ecugYXxcVKPkFo5+Gd
 ccX3vH2C6H8fsKEurmD36s+rKeOUoyc/PI8mP+J6+N+g4z97ddb24smSDPVnzziiyhez
 pyJF5YAEFcAF6+cAEYsp9bj/SBAUK6IfmhBZX6Ap3jT9rV9FHzQeH20rzA5ctbAJIQao
 UtoyvLBRY3e3DMafTJpC82aoakB5h8AvdF5JI6DJaRtf1IJs0uokmERqEEDUMPFQV/TL
 gjlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797245750; x=1797850550;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=hluJhgmmpZGlVidW6M33zDkDHFNk7hLNwgRtkCguyjc=;
 b=cHpxsOBOixpXl5hwDQXRPC4sBWQk5klx0JwXTVyq4MdIN2PO127Wgp2oAQ0vaUmQbD
 ZUaPwmpQQJG5dwFrh/ug59D3JN9mTDdq31pDgWqHc6ybY5us90e49ri25I+PGzuWmKL8
 M8Ru8BAlO1biPVMDJ8Kqt/5Ls3ixYLGS9SOoObYNTbhIb8b13LoPeiKFsX2kYZfNArLT
 DtNpSPbsgySKdrdcOhwsPuQavg3V8eftDd+MdItoFVN20B7mmunB/2p6lhljI4jpzTDY
 OVZKjQ6afZEFM0KRdG+65QQfPhEjqzVIs4uT+1HfQ1jjLFzFuXiXCCJgi4Dl/T68MKFj
 A0/A==
X-Forwarded-Encrypted: i=1;
 AL+hErEB8oCZuOUzjmEfKbd58pxLLqUvMA/ARzuiMG1ztpyPV0kC1xvdnuFohKRjmncE0EZx5wko+cs=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z+B2ZbbMhAN7wkHzFQc4DRUhbI/NBXx80zFmBwYRekfZonjKUhK
 5QMWBCeLHzUh20h/rX1hmx8s0WkzNF/Vl2s7zGL7kqmsRc3ZowJUOp/FlwTzZWWP8c4=
X-Gm-Gg: AZFdTZcZBQK4AKA589fMMdbh86Qyd2jnkW00yAAVtFckBTFX6YrON5HXbyHtkb1ByMS
 0+diesIlKcj7lOOE61u7wUfp8fMSquf1oenAdGqgC0id+Z9kv1ZJ+vRK1Dxjil8TrkPZrADx7e1
 yCXNJrB67bgW2ovmUBzvO66mA/eSoDOoTPG7TLnnEdG4kYuIH5+KxF8Px6uLtLULkAt3X8UOxji
 73XurTGBWYIrZf507FGEOFyf7qYoykeqErCudRRwnl+knC51T8FVOAmbFHUZsxFJHhwnLgwmqhD
 JNZZ5Q3rucO9F7aJfcAPfQ74/C/mflDpXfkkvvFlDU3ARtDvqZWdP5TYYc9iHmuASI9XKnx3dm2
 8f7VtU9NbHxLPvkAgQfE4TFVZfOmwePRpdIVqNFSrodJZW4X/1PaiYJulTZfNsRzZdATs3ro5K2
 X/sJ8f4fgc3MuLLKRlUpaQQSSYzppEh8mwHq6rtH+b5w42jmwe/GVm6wsQJtuFJKPSk7ICpzn0X
 XoDtnEyfRcBAolSZZWUT3KRIHDcQodcoAkX3O8/G2i9wcqo4F+x1Y09OHD09Bb5tpoO7SORYCtP
 DPa+bQkfmPHcC2bWJpJg3NtRgX/sJP2UHA0=
X-Received: by 2002:a05:600c:83c7:b0:4bc:355e:a1e7 with SMTP id
 5b1f17b1804b1-4bc36818cebmr100129745e9.4.1797245749996; 
 Mon, 14 Dec 2026 02:55:49 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e64c2091ecsm9655279f8f.9.2026.12.14.02.55.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 02:55:49 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Marek Vasut <marek.vasut+usb@mailbox.org>,
 Fabio Estevam <festevam@gmail.com>
Cc: Lukasz Majewski <lukma@nabladev.com>, Peng Fan <peng.fan@nxp.com>,
 Stefano Babic <sbabic@nabladev.com>,
 "NXP i . MX U-Boot Team" <uboot-imx@nxp.com>,
 Tom Rini <trini@konsulko.com>,
 Francesco Dolcini <francesco.dolcini@toradex.com>,
 Stefan Eichenberger <stefan.eichenberger@toradex.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 u-boot@lists.u-boot-project.org, mehmet.fide@screeningeagle.com
Subject: [PATCH v4 5/9] colibri_vf: use the VF610 clock driver
Date: Mon, 14 Dec 2026 11:55:38 +0100
Message-ID: <20261214105542.2553543-6-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261214105542.2553543-1-mehmet.fide@gmail.com>
References: <20261214105542.2553543-1-mehmet.fide@gmail.com>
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

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

Enable the clock driver, also before relocation, where the console asks
it for its rate, and give the early malloc area room for the clock tree.

Drop the 50 MHz NFC rate of the device tree, the VF61 one, so that the
board code keeps setting it per module. The other assigned clocks now
apply as in Linux, which moves the FEC timestamp clock to the 50 MHz
ENET clock.

Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
Reviewed-by: Peng Fan <peng.fan@nxp.com>
---
 arch/arm/dts/vf610-colibri-eval-v3-u-boot.dtsi | 13 +++++++++++++
 configs/colibri_vf_defconfig                   |  2 ++
 2 files changed, 15 insertions(+)

diff --git a/arch/arm/dts/vf610-colibri-eval-v3-u-boot.dtsi b/arch/arm/dts/vf610-colibri-eval-v3-u-boot.dtsi
index a4dabc69428..4413ca6b06f 100644
--- a/arch/arm/dts/vf610-colibri-eval-v3-u-boot.dtsi
+++ b/arch/arm/dts/vf610-colibri-eval-v3-u-boot.dtsi
@@ -19,10 +19,23 @@
 	bootph-all;
 };
 
+&clks {
+	bootph-all;
+};
+
 &dcu0 {
 	bootph-all;
 };
 
+/*
+ * The same device tree runs the VF50 and the VF61, whose NAND controllers
+ * take different clock rates; the board code sets the one of the module.
+ */
+&nfc {
+	/delete-property/ assigned-clocks;
+	/delete-property/ assigned-clock-rates;
+};
+
 &iomuxc {
 	pinctrl-names = "default";
 	pinctrl-0 = <&pinctrl_ddr>;
diff --git a/configs/colibri_vf_defconfig b/configs/colibri_vf_defconfig
index fcff654e4e1..0a3977673be 100644
--- a/configs/colibri_vf_defconfig
+++ b/configs/colibri_vf_defconfig
@@ -4,6 +4,7 @@ CONFIG_SYS_THUMB_BUILD=y
 CONFIG_ARCH_VF610=y
 CONFIG_TEXT_BASE=0x87800000
 CONFIG_SYS_MALLOC_LEN=0x0220000
+CONFIG_SYS_MALLOC_F_LEN=0x10000
 CONFIG_NR_DRAM_BANKS=1
 CONFIG_ENV_SIZE=0x20000
 CONFIG_ENV_OFFSET=0x180000
@@ -69,6 +70,7 @@ CONFIG_NETMASK="255.255.255.0"
 CONFIG_USE_SERVERIP=y
 CONFIG_SERVERIP="192.168.10.1"
 CONFIG_NET_RANDOM_ETHADDR=y
+CONFIG_CLK_VF610=y
 CONFIG_DFU_NAND=y
 CONFIG_SYS_DFU_DATA_BUF_SIZE=0x100000
 CONFIG_VYBRID_GPIO=y
-- 
2.56.0

