Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DC33606A333
	for <u-boot@archiver.kernel.org>; Sat,  5 Dec 2026 15:59:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=o9vGzx7W;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AqUk2lQJ
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2589C82038;
	Sat,  5 Dec 2026 15:59:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yB9ZHnH9jWCb; Sat,  5 Dec 2026 15:59:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C97C781107
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796486343;
	b=W6J1g5g0tVzk5moq5xUCT6Da5tGhBllR9D6GCalJ4zbcYQU0Ni4UKljUT61rTwZ0f6oY
	 qZIO2Rfn5HkxcnwboEF3dEIb07vGS/4qzpzsktMgkLzxWimqlnK32fDmbfdg5Up9Jcuoq
	 gdFNHHG7+CKjok1c3W5Y/83WPLe+wwqubRTN/1tlY2hk1rR8q3LesVDlSiZw+A9+YQZI/
	 N6HsbVVvVoI26drnTHdyv2CtV4yfpnnDV/mE4C5oVmUB6k7+Zx5vVEDOUoXCgALerWrj/
	 +n8DW0OjZQ80gNlbP1MYO2T1p7j1DnyI4h36nfvx5ypSa3aS9b3ZEpfg537PcArPtuQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796486343;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=lUeiRR0Bt3+VLEC7O9p459itaOpt4Dz3VBBrChOg8SU=;
	b=DjeYKrTXZNOMAllsXyPi7+T3D6LvlncIbcCXHBlAZQ4CMVFCiVjRjVXVHo43ZG/eqjPh
	 hTTqoOEBr/kyB2bLoWy+CIZvVr8ItdeZB0Aoo1TXW224UBt2+MPLC58oTupHbcn610WQk
	 XxBNUzJ3Jd0t7bMShoHG4n0sIvqM7tdLJ3m/NgMfzcUhkbPeM3nkH/s14VoTr4fsQUjii
	 NwVROaDr4aRV9oea8TcYz/3Dm12h/zA/c7ndo2UAUvp/B9/L+YY2kDKnB1NwM+bLlJN9S
	 3qeKayWG9+1EwmsE5av4ZTL5llFY+4pFKdkBClwDANcy5EWK/zQVVU/8BKiWdOwnPKw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796486342;
	bh=lUeiRR0Bt3+VLEC7O9p459itaOpt4Dz3VBBrChOg8SU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=o9vGzx7WfkJMO6+t6J9FWsjKUt8Fgkzncqnvv5hQXk2x4+A2HCYbd9InlFKrL7P9w
	 +Gsdng71wOJbrrW1bzITEPe8mIgB0smGPuiX3S2sWQz9acIVo9M+Pt9DQpuiQLedHK
	 anVLtlOghbkNW8BcWfZBn+dtZAM7YqHsua7guOwB3bsgCdCGTz9oE06AKb3GuiOF54
	 Nr2+fcjjOV4o4qhaRAs0f01Hoq2C4fBXeKtki9pn6fCvcwBUdWwNVJA5OxtHidumEK
	 ruX/BS8PkXjjcyRlbxrOak5cmfOeu3P5r43klhke2cILMlDkAD3logHIDCUrnYpZlt
	 Y8IqeSNxPF/5A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C97C781107;
	Sat,  5 Dec 2026 15:59:02 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 57723158
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 15:16:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 3DC84400A7
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 15:16:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2RDffzNlaRSi for <u-boot@lists.u-boot-project.org>;
 Sat,  5 Dec 2026 15:16:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org A337E40063
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::636"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::636; helo=mail-pl1-x636.google.com;
 envelope-from=iuncuim@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=AqUk2lQJ
Received: from mail-pl1-x636.google.com (mail-pl1-x636.google.com
 [IPv6:2607:f8b0:4864:20::636])
 by smtp2.osuosl.org (Postfix) with ESMTPS id A337E40063
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 15:16:35 +0000 (UTC)
Received: by mail-pl1-x636.google.com with SMTP id
 d9443c01a7336-2f07a960666so19021685ad.1
 for <u-boot@lists.u-boot-project.org>; Sat, 05 Dec 2026 07:16:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796483795; x=1797088595;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=lUeiRR0Bt3+VLEC7O9p459itaOpt4Dz3VBBrChOg8SU=;
 b=AqUk2lQJARtw9ImtA5EYPdmOd5RrrNynl7p5oiObZWFLmrhBk/KxjDTu5QAw65gwRm
 YE1+QxflBGkWjC/M/QYG3RZ7AOAJRaHp/1zlkR/aGLfs0SvFFkLS7YLTnrJYwQUPfGVG
 GQGFth5nB9YNMZpwTOXlDeKykXQtC8jj4FRtXDjHL0Uni4bb4MLFVH44YZ9vEo3Ej090
 UBwtglKbqfop6LEkHWZwxztvoVTtErKvm/xkMJ3KybK9IGKakLDrFKtAQGzWLv9MbD/+
 zpWSLfXw/N6/bh3RNHYVstPZ7R/0Q89Hxj0K3lRdkK5ZxuseUAowYflhl89L5cObX5ft
 K0Vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796483795; x=1797088595;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=lUeiRR0Bt3+VLEC7O9p459itaOpt4Dz3VBBrChOg8SU=;
 b=EdrNBK0lQ9KNefYxX0lFgBlpahxUSKiz0uURgBBeQW5ri0NsccV5/XiM3QHbzuXwYa
 QMzb+2eJm1K1eWECC7PGFeUtT+is4ieTBFwdxoYZX/yAjatGAwsZcJKekgM3wqH0mmp7
 yVDXYqC2yscJi1QeX5SuIWrnyKrjtRCEgR3XexV6Sl2NX0nwjc9o1+fY0cHPnurZrGh/
 Cg/oVSmduX29ObCZY3fI5pedkNCvMi7HzK4AEPLczGop0XKFOrfpPDRogfamBJjI8Yf/
 2E2FnrEnn7si0lqYEiyydDFhOQGhfejGCPLtE9xjH0cFVB6lih8YUQefJyJ1oH3XFdYo
 OhRw==
X-Gm-Message-State: AB4q+uF82cNpMlOKFcYsFFCT8INsAtzy1NNC761oaZESlRqDzkAf5EZy
 0WT/Uf8ACe38Frl/H0b8nu7mEPNzBptzUm2tLPxhU8t2QfRVMj1V8++5KS742WmM
X-Gm-Gg: AZFdTZcGvfLedsT6MmEYTJJxpQVvYAGyEF5zeRwNGyZpLrQyYVpyayoVkRPK7xSWDDR
 UxNkaMf6Vf66Q4otVh16E2RZDJQnxPp0MQbGFrVf7dKfnJE12mhv2rF1D3NTxpkcXPxRTtDP1yD
 FV0deXmqTsdX4EFYFdM3/f9x9oyBrg5AlPtJAXzUwJZesxSZKP4Bn+xMPYSshkhVDoZnEnwmlfX
 qvV6H0cBw/9Vg+0IpEseXuAOvrVsBx7CcGyYgLGJfcZQ8gNes0Rp8evH10HeVq33urDVffvYdHo
 p+4e3t/Q7FdGyWAONq1h/U7DViIyiam7G0mfwPS4hKQt9GOucE9k8hDRd9LJJsWPk2k5ei42wmy
 u9SPImhL3J6raciwdjiIdD0AYLZQWJUZ3xfgaaZ9E1ih2uwJ5vGm2oURvDJ1Ss3qAxEFz3xXc1C
 2/CmG6Wyk9qvVcPNUCb3uT0KbRBxWSIZS4czZQdNZ2ocKH+3XwjBavtR2zUsPkmBWYmDGrebuvN
 fL/lrLPknCGr82EGvT8+AgCQwtyLEmpJiqxDzbWvlag9vAgrXb34BSMRsmuHbYOr3hCkMke
X-Received: by 2002:a17:903:1104:b0:2e6:1c21:158d with SMTP id
 d9443c01a7336-2f1ba224d2dmr58772035ad.50.1796483794734; 
 Sat, 05 Dec 2026 07:16:34 -0800 (PST)
Received: from archlinux ([2605:e440:15::152])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f1b7963001sm27110625ad.62.2026.12.05.07.16.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 07:16:34 -0800 (PST)
From: Mikhail Kalashnikov <iuncuim@gmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Andre Przywara <andre.przywara@arm.com>,
 Jernej Skrabec <jernej.skrabec@gmail.com>, Tom Rini <trini@konsulko.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Hans de Goede <hdegoede@redhat.com>
Subject: [PATCH 4/5] [HACK] arm64: dts: allwinner: sun55i-a523-teclast-p85t:
 keep backlight on
Date: Sat,  5 Dec 2026 23:15:27 +0800
Message-ID: <bcefa45cd36d97eddd9a9b3c00c14b84f3f3e867.1796482286.git.iuncuim@gmail.com>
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The P85T backlight is controlled by PD23/PWM0. U-Boot has no
pwm-backlight driver for this board and gpio-hog cannot describe the
third GPIO cell used by the sunxi pinctrl binding. Describe PD23 as
an always-on fixed regulator so that the panel backlight stays on
during boot.

Signed-off-by: Mikhail Kalashnikov <iuncuim@gmail.com>
---
 arch/arm/dts/sun55i-a523-teclast-p85t.dts | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/arch/arm/dts/sun55i-a523-teclast-p85t.dts b/arch/arm/dts/sun55i-a523-teclast-p85t.dts
index 98950bb4fa8..2a8a5068ce1 100644
--- a/arch/arm/dts/sun55i-a523-teclast-p85t.dts
+++ b/arch/arm/dts/sun55i-a523-teclast-p85t.dts
@@ -62,6 +62,14 @@
 		gpios = <&r_pio 0 7 GPIO_ACTIVE_HIGH>;	/* PL7 */
 		enable-active-high;
 	};
+
+	reg_backlight: regulator-backlight {
+		compatible = "regulator-fixed";
+		regulator-name = "backlight";
+		gpios = <&pio 3 23 GPIO_ACTIVE_HIGH>; /* PD23/PWM0 */
+		enable-active-high;
+		regulator-always-on;
+	};
 };
 
 &gpu {
@@ -145,6 +153,7 @@
 &pio {
 	vcc-pb-supply = <&reg_cldo3>;
 	vcc-pc-supply = <&reg_cldo1>;
+	vcc-pd-supply = <&reg_cldo3>;
 	vcc-pf-supply = <&reg_cldo3>;
 	vcc-pg-supply = <&reg_bldo1>;
 	vcc-ph-supply = <&reg_cldo3>;
-- 
2.56.1

