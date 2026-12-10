Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48AE6606A31A
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 22:37:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Sg7tJvb3;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GwK/uPKu
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1915280B86;
	Thu, 10 Dec 2026 22:37:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id C5nhavGsu0MZ; Thu, 10 Dec 2026 22:37:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 606B280AED
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796942222;
	b=Um8/zcDbrmob2gyEEOpPeoh7+kA268Giw8cLrOVgbb8gj0P3su99FAyx/UW1byLIz+4B
	 zkN6LuWu/hRdw2Ueco6v81+Dx02O+9Y+I56/yK2gXVRFRNRkuOKUOU9bhQt2Gc5g04s6j
	 vVvz6FIjdTnkGk4swnSX2oHD21d0tnSHyX3rF5EgM4XVDPS37dWWdxSfDUNFGp28J2MlE
	 NazfDJi0F1o0O4miFZMW4WmVrMarpHFEj0z+jGSVJM4XPpxf43oscq3p3YAtBrwRWU6f1
	 fH0J+pM5AWRax8jTlQ87N0vTd8nAY5gdK6iiP2YOb/jYORIiJoHfSrztvVb6C1fr7IQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796942222;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=G+cl88VBZgduUV727lwkO+dx8BiHqldx/PlnES6o9LU=;
	b=Hs7R1cuysagLqTYkUeFfbEsBWOGmN/PBfOxMQZ0p4hklb1Rr8qGLQ8hJSvRkTddGib69
	 UoMoKN7z9UgGbVQY5UP89Pmb247qzyQJJnYYf7mmsrfufXVVAbpqqYcNOfP8eKfqQg29t
	 TRQrqvMs6nwLWwHDrC20hHlzU3GrePOuWuJXzx+DYQhmV/JwyzZI5N2z2r/UVN/oIhhCH
	 JfE8BxBFTbf4Qs9XZZKStfkMcvsVIrF4AbP71VxMXzYII6iTP3z3P+SwqRULzv/0Jjj2/
	 APaSYyxO4/hM20OUxRdR2VMvM3Ag1nUcbPqmd3C/nfJ1UzCUIpkNWWJ+aGU80OvXA2w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796942222;
	bh=G+cl88VBZgduUV727lwkO+dx8BiHqldx/PlnES6o9LU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Sg7tJvb3D1i6u2tB8juPHsa6jYjGtRCClaKdWo7hkmfxzgwha9VPljDpBd92sXMX5
	 /f15w30hb6lWk6S+wGgk2Vl6RWSeaIhTxlT7L6CHgN2Ld1peMN0kEtD9AJlgXPqp3V
	 yWwidlCA96CDhR4GkI6ALoigXyyc9o/WmOe5bbvbgcw/QjZpEcE0qgNNO6yAPikJe+
	 KsFDW2x5bM7CK0Yb9JktRz06lgjdtLOuK22+xJR9cdlgueaRhelnG5GmGhXODSK1Hc
	 mXFzUb/mQWJzib6GvthfCqntgADHTjh9ewC52VkqgK3y8HPlnMj6CWAbOTFAvwuLcf
	 Wb8byXGNNUa6g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 606B280AED;
	Thu, 10 Dec 2026 22:37:02 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 63C6AD3
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 22:36:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 4A1B160AE4
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 22:36:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KvJqIlI9KFhq for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 22:36:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 89A8660661
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::2c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::2c; helo=mail-oa1-x2c.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=GwK/uPKu
Received: from mail-oa1-x2c.google.com (mail-oa1-x2c.google.com
 [IPv6:2001:4860:4864:20::2c])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 89A8660661
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 22:36:54 +0000 (UTC)
Received: by mail-oa1-x2c.google.com with SMTP id
 586e51a60fabf-451a49abd8aso187745fac.3
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 14:36:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796942213; x=1797547013;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=G+cl88VBZgduUV727lwkO+dx8BiHqldx/PlnES6o9LU=;
 b=GwK/uPKuoamKAbZQiPE6MPhLSNQI0uoaWnyQeEd64KW6W+arEmNPl0U8ZIUJdUKi43
 Ec/U5AUQ1FhWhhlBPIdgPbqXWAeTb7+A0bL/csumFsyukb9Hy07valzwAuBovEl2LAyk
 nek/HIm2jWrbWa66kKKPOH/tAitq8FNlJx5TwM4bM9HAtJS4oyA7H2gushkj9Jtdg2DZ
 vAHoFfZe/R8DLVtvHNeD2K3isc0CvmM70futOvhvhUDKzVe3uajojEZW/tSrjHjEYA1z
 Z/WRkNKpPnIrW2/wAZ7IoBhBvufHbYiiFokq0Ih6/ypWhn5PFcXp11n3qlyyJ0Smb4nF
 9uPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796942213; x=1797547013;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=G+cl88VBZgduUV727lwkO+dx8BiHqldx/PlnES6o9LU=;
 b=NhJAsznlSMW9KFH0PlD9s+ad+qrles9OUVbFHepFxW4i9rODAwi02fLv/tB/WTsVqW
 XzPx+1Wt15g+e8BSl571ABPllWk9HNnabBxkO7QgMwdbI7vCht1CXnkMlnJzmQwINbYN
 0YX47x3DZZ8KHezHfFQ+bQZrjYeo49Px6SojTGWSjogv3fFUIOtxZXUq55/2XYarNOub
 g7CSrFpRMzGmsy1LVOKooxw9Km8BYSg8uwzW2YUb+mDUO5o+l3Lsorl/IEA5dfCDpcx5
 jxVeCnV1pwzZVpP+HX5ThnDEVcWyeMidvz9vjEtj6qR7yXarrMEbAGuskeb/uOql1Vpj
 Kezw==
X-Gm-Message-State: AB4q+uHV+Xoe9NmDjt4xUy1LqXyXV/55OmGDwuGFniAcLC8qGm3mZZVA
 +O5kJn7QOUL1+fW4mrG9mcuKV5lJEJfQLX6XSLEtBRsAFxtlvNSvK6j+
X-Gm-Gg: AZFdTZeAL38c7E+JMgXsuFhygymC+voliNxpp4zj1gbnyHDB+GaX7xCVGLZGeBpNcTg
 npiIMHB3FzEgrs8lGLDrKtnsBOoDCF6W4nvtupwbbohsmL7Q9rxYIp2krBPpWFvol+rKYkFNnYa
 aOQcRWVM55kHx6xxHJU4xjwx9F+p3XNvixWdSLvVadcYnSRfsEN5zfeyZFTCKTTByojZj0t8XIO
 WH9OKhAgJGtIOoJTOy7yg6dh6C+wvSfIbui+Ge8Vs+Q2olX2IjkETDWNtm+/CiiCV7vTcmVfuJD
 AJXp8TlqQ1HzRa82/DOwE09ndIMg3Y2JLPXDq9zs+b6IOhxb8wjxoO0VhWEHPc0WhIcBki1FTee
 D14A4ABgwWyTu3bE6hCcsWNz3q9SXYxk47WEZuLcP3/seC3H9t9RxtbNPxLLz5/CI+kRuZ8v1o9
 D8sfZh6csRNL/SOSkvK+SYRNhOJLt4Towx5Bq5CFBeJVzem6642lAFNpsZvjna724vOO0JMvhGJ
 iqbwbQhckbtwFwYkIZZhbuMtuCQ+EKgEfTV121UE4RpevdjzyBJiSXeN3zQWCVR6/6ZuVBcwVcL
 CvWhx7OEMhh2iRxZp+BJGiJrDeako5YIUp2/0Gew3SCdZOLnE7IvkOJ0eU7UWKA58yHYZxriTF2
 lkmN2ka3uvO+EOWgc3hO+etWXf3iKraIE+fvF9VZ+LO9PfPOPom/S2yiYh1dTutCUdZ4yPLR7ao
 QG6L3x31hikWr591uU+fyxXfBy5W5rtGlibGZaQIPWgzGVOJsstLHlvO4T1LCMN+HN8dwXJuxfx
 n0WXBRKGald4j+oZ5tHUthl/w==
X-Received: by 2002:a05:6870:a0a9:b0:4ad:9731:ba9b with SMTP id
 586e51a60fabf-4fabd97c266mr549886fac.6.1796942213239; 
 Thu, 10 Dec 2026 14:36:53 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4fadf54167dsm361260fac.15.2026.12.10.14.36.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 14:36:52 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 15:35:03 -0700
Subject: [PATCH v2 4/9] pinctrl: sunxi: add H616 I2C3 function
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-submit-xpowers-acx00-ephy-mainline-v1-v2-4-8a9d94a39df9@gmail.com>
References: <20261210-submit-xpowers-acx00-ephy-mainline-v1-v2-0-8a9d94a39df9@gmail.com>
In-Reply-To: <20261210-submit-xpowers-acx00-ephy-mainline-v1-v2-0-8a9d94a39df9@gmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Jerome Forissier <jerome.forissier@arm.com>, 
 Tom Rini <trini@konsulko.com>, Pranav Tilak <pranav.vinaytilak@amd.com>, 
 Sean Anderson <seanga2@gmail.com>, Andre Przywara <andre.przywara@arm.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>, Marek Vasut <marex@nabladev.com>, 
 Michal Simek <michal.simek@amd.com>, Simon Glass <sjg@chromium.org>, 
 Johan Jonker <jbx6244@gmail.com>, 
 =?utf-8?q?Jo=C3=A3o_Loureiro?= <joaofl@gmail.com>, 
 Anshul Dalal <anshuld@ti.com>, kongchen <3305708832@qq.com>, 
 Chris Chen <chris-qj.chen@mediatek.com>, 
 Alexey Charkov <alchark@flipper.net>, 
 "Lucien.Jheng" <lucienzx159@gmail.com>, 
 Casey Connolly <casey.connolly@linaro.org>, 
 Daniel Golle <daniel@makrotopia.org>, Peter Robinson <pbrobinson@gmail.com>, 
 Julien Stephan <jstephan@baylibre.com>, 
 David Lechner <dlechner@baylibre.com>, 
 Richard Genoud <richard.genoud@bootlin.com>, 
 Junhui Liu <junhui.liu@pigmoral.tech>, 
 Lukas Schmid <lukas.schmid@netcube.li>, 
 Neha Malcom Francis <n-francis@ti.com>, 
 Siddharth Vadapalli <s-vadapalli@ti.com>, Heiko Schocher <hs@nabladev.com>, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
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

The H616 routes I2C3 over PA10 and PA11 with mux function 2. Add the
function to the H616 pinctrl table so device trees can configure that
bus.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/pinctrl/sunxi/pinctrl-sunxi.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/pinctrl/sunxi/pinctrl-sunxi.c b/drivers/pinctrl/sunxi/pinctrl-sunxi.c
index 099280ef76b..b1e64c3537e 100644
--- a/drivers/pinctrl/sunxi/pinctrl-sunxi.c
+++ b/drivers/pinctrl/sunxi/pinctrl-sunxi.c
@@ -741,6 +741,7 @@ static const struct sunxi_pinctrl_function sun50i_h616_pinctrl_functions[] = {
 	{ "emac1",	2 },	/* PA0-PA9 */
 	{ "gpio_in",	0 },
 	{ "gpio_out",	1 },
+	{ "i2c3",	2 },	/* PA10-PA11 */
 	{ "mmc0",	2 },	/* PF0-PF5 */
 	{ "mmc1",	2 },	/* PG0-PG5 */
 	{ "mmc2",	3 },	/* PC0-PC16 */

-- 
2.53.0

