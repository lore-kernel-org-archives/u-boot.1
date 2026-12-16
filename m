Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 942CB606A31D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 11:33:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=j4zsFivK;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=lz6LQ87l
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 706FC82261;
	Wed, 16 Dec 2026 11:33:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hM-gh055YW7X; Wed, 16 Dec 2026 11:33:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6DE6782266
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797420812;
	b=nAxaL9tdaW+vhv4oHusDqnC5ALz5bEar1YIJV96OioeWemnZR7bI3qD7rCEIBbujDo0J
	 ep/vnY5w8NpE2xg6q3bp/shcbq4JHdIwlVKoDrjwwDE4nOsLc5t9qTGihG/9uDcbv3YGp
	 oAxLpEc7rgoZ+k0tGyVBQlcDM4qWv+1pY5nIDfhgssfCTYQvhkUFHo5cQ+XA7kI/csdtl
	 cMwTvJOeWUAxC78wdum81quuELotbezqblvlRbUWNDSulReyxCZFOyMFH8GU8FnEPw8A0
	 vkOSCmPz2zEF3sNaGQUBpRP70X2jfmaId6MJ1/UXMqbzErXZ7XI83oZcv0IQtbGkLEg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797420812;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=K4H3sFLDtt42FpABG0XFyikFzBVXr6GOrnxI1tbYYuQ=;
	b=OTup1hjsMQNvflOkltS9S+jfYa3/KFoOSjNuA0hyV/fc8c21n0TlvWr3H9qbvqo+WmeD
	 jvwpdNJIgM8yMUjl9kSswZC6YXo6E9jrrQYE164+zX4NXhTOY01jytitxYsVuSrIA5clf
	 G2PBruXlJUafmUNpD6zOq2T7IaUhxm8IxgtB9OkcnIA/mVW1+W9bjDJu5PCs2w7x9dMzb
	 Cjnx3vgQ1WE9L3B4RAsxtLWDcwp5y7zageoMTkXfG1IQ6gizSy1j5J9XEG3UCgg3eWybH
	 5XKW02KdRI3L9tlorzBHxWp4Yv2ELaT+SWxfWZbFynVTTD53I5kwbTVOQH6xeDkZ9DA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797420812;
	bh=K4H3sFLDtt42FpABG0XFyikFzBVXr6GOrnxI1tbYYuQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=j4zsFivKQfGNcVgJqtWXldYglwTAojpMXPTTzF8HJqeTMM4Htk1yNIk0zU0GX+o/d
	 lNXgHsXixVaVjki42AdJgkBJEqVC4SkiNHyeEuw7nshFo3XewPyuA4J4H1Bcezpmgc
	 uxa6vElm4dMsfkFe9yJ/jZsgB25XncJX/iWIRqUJW4NRoDvWsQ8oJhd+j1vNX7p2b5
	 69/5WXOtUc+xbAO44BxcAt9CwbTR1tRgnFyMLrBVo4DQyV0UMkxt0lDsTcSK0hCed0
	 QcpDsDUMRVc5RsaZtmzJ5X2El1ntU1sSPtVlPLS6PsJUkD5af9SaWbaZqG9MW2PptN
	 O3hLEPhIlN48Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6DE6782266;
	Wed, 16 Dec 2026 11:33:32 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 96AA31BF
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 10:00:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 8865040AB2
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 10:00:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YSIpqz63DOLp for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 10:00:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org A0062406B8
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::634"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::634; helo=mail-ej1-x634.google.com;
 envelope-from=anders.roxell@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org
 header.a=rsa-sha256 header.s=google header.b=lz6LQ87l
Received: from mail-ej1-x634.google.com (mail-ej1-x634.google.com
 [IPv6:2a00:1450:4864:20::634])
 by smtp2.osuosl.org (Postfix) with ESMTPS id A0062406B8
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 10:00:15 +0000 (UTC)
Received: by mail-ej1-x634.google.com with SMTP id
 a640c23a62f3a-c557cdd2c54so25096866b.2
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 02:00:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797415214; x=1798020014;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=K4H3sFLDtt42FpABG0XFyikFzBVXr6GOrnxI1tbYYuQ=;
 b=lz6LQ87l/PsJvALPdyFy3hUtAZxkqOA6c3Ni7y8m06OjdOpq8i3ZM+5DmM1rfOSgdv
 BY4CwLClo/66KQEZMtULonrW2dys8+MWKi/06p4rfknZLFOUtcrGPueIL50Mq4kQBS5o
 eeN8/00ozGJ0mYPPhuHHYA0ZAa4w1iOZRY8vVFNNSVH1MBOuAuxMlRO+rg1xcCcRD5mj
 JBLGmYK3mC5TeDxlKjbQKIUNcrER94gtuqubWCYrV1LbRSuaJABy54cNhQtDrEL5r/PR
 bTb8NQdOjIGZ8o3bAkt9ezVEvCOJlMRPpjHq809yZ4ld0YQOCqdOqL7kuLKQi12i8LIv
 2+yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797415214; x=1798020014;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=K4H3sFLDtt42FpABG0XFyikFzBVXr6GOrnxI1tbYYuQ=;
 b=Cyc9A7tE7FhtCXhBydZXeQLrBT8NhemJX4jy45X7T5/Dxl8ACTF4Qw3YOBEJdTmSqM
 EOibQDFOl1E6+SZOIk8o9v9kGINLtViv9Lqra8JGOz6NSWY/yHVltAOSRX682gz4bo/E
 SslV28yn/5x4f4Sdcbkug7zukAv1w+MK4j2RkwgyzYp0F52f25/lZ+z44eLd2RDEozPz
 GaoeSsmGWvFPcYYcy4YgBPAkM9CF+m7bcNvpKZB1Fg0xb/BRgPl190+Bd5i3R9L932Ce
 UsTYTVTfe7kxOPSzdB2fXQSxuAaOxQYSQEdp+sUcmLRRAB9W5Dm4ILiVii3EKdw9e80D
 sRUQ==
X-Gm-Message-State: AB4q+uHgYqPUX5Zp4PbeSL3DFAP0szHMN96xus8CEnmXaxjpW31E8nBr
 2LHK+Vo96+qghoX7q9MJLiYAN15h+VnmX2P7rC45EFtBbnhGjJd8GfHYooCPQRZXgGMeNZVdmF3
 /TEq+
X-Gm-Gg: AZFdTZeoUGVwviNgmxFdvQErLDZ6WOPPrPaxIvzjOu3ZdR7imFfI3V/cpNN9XAXJ0FP
 HQYm+120W/rjVqVFjSjTZRl+/G1ymYhqiNx8iwaDYpGObBZFL8tcSbDI9oRjj/vJYfvL8YZ24iQ
 ySEE9uGvgRsTsPmmypbWxB5XWkodD58JkT4F9WMX56RBdAxP39fJR0ydvQUMeCsd6JIXiRW1TV6
 ycdSXkmAL94SRo5P/fYpf62qblFa91bJjXY6NE2PM66qKjJrSWmkFHi7N5ThhheGB4xsX+2elc+
 +sKsTPCie7pUZ9Lv2+m9ZNm+OoIFbGUB/n2F0QT+tZPqn3TxRmKRTeSfpahjeJvi5IVB1yUVrch
 tZIKVBWF4rQz1MU6ZQ7WQpGLtWwCA64qXWYjUKA1HANUT1GWQN7VgA4gqlcn/I6jBQ/yqy33LNH
 1X7ka59ZO77VGvuNV0tToB9biXcWGjtVcxi6slfowintAx2LUWAZ5xOuD7IbdrfAb9ouinBOEV4
 7fTM3cF1aKG68QOYVFLgiJY9w5n7ObMNHAOX05pY5NsIP2EahK/gqBmiXpmXRDKd1n2sEkVjY7j
 A3LsH5R681wKOIOSMNAYDt/B9Y/Tj/M7tUBNxWewH1yDRo+zHhS6MIQhAbDQSyGJWnhPJOC8E+Q
 XRFaWp4aFVMb6GOGdGm0ahHI+UKTU0aTfbwSka7xccdTcilUciJ8m2A==
X-Received: by 2002:a17:906:ccc6:b0:c51:f757:12ee with SMTP id
 a640c23a62f3a-c566e6090d1mr184957866b.3.1797415213816; 
 Wed, 16 Dec 2026 02:00:13 -0800 (PST)
Received: from monster.taild06a60.ts.net (c-85-229-7-191.bbcust.telenor.se.
 [85.229.7.191]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5670e90714sm63123166b.13.2026.12.16.02.00.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 02:00:13 -0800 (PST)
From: Anders Roxell <anders.roxell@linaro.org>
To: u-boot@lists.u-boot-project.org
Cc: marek.vasut@mailbox.org, trini@konsulko.com, ilias.apalodimas@linaro.org,
 michal.simek@amd.com, lukma@nabladev.com, alchark@flipper.net,
 jerome.forissier@arm.com, dlechner@baylibre.com, anshuld@ti.com,
 sjg@chromium.org, Thinh.Nguyen@synopsys.com, mkorpershoek@kernel.org,
 love.kumar@amd.com, quentin.schulz@cherry.de, s-vadapalli@ti.com,
 Anders Roxell <anders.roxell@linaro.org>,
 Jerome Forissier <jerome.forissier@linaro.org>,
 Jens Wiklander <jens.wiklander@linaro.org>
Subject: [PATCH v13 05/33] usb: phy: add the usb_phy helpers needed by the
 resynced DWC3 code
Date: Wed, 16 Dec 2026 10:59:31 +0100
Message-ID: <20261216095959.2079218-6-anders.roxell@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216095959.2079218-1-anders.roxell@linaro.org>
References: <20261216095959.2079218-1-anders.roxell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 16 Dec 2026 11:31:20 +0000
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

The resynced DWC3 core includes linux/usb/phy.h and uses struct usb_phy,
usb_phy_init(), usb_phy_shutdown(), usb_phy_set_power() and
usb_phy_set_suspend(). U-Boot has none of them.

Add a cut down version of include/linux/usb/phy.h from Linux v6.16. Only
the parts the DWC3 core needs are here.

usb_phy_set_suspend() is a stub that returns 0. U-Boot never suspends
the controller, so there is nothing to do.

Linux calls usb_phy_set_charger_current() from usb_phy_set_power().
U-Boot has no charger framework, so the call is left as a comment. It
marks where the call goes if someone adds one later.

Co-developed-by: Jerome Forissier <jerome.forissier@linaro.org>
Signed-off-by: Jerome Forissier <jerome.forissier@linaro.org>
Co-developed-by: Jens Wiklander <jens.wiklander@linaro.org>
Signed-off-by: Jens Wiklander <jens.wiklander@linaro.org>
Signed-off-by: Anders Roxell <anders.roxell@linaro.org>
Reviewed-by: Mattijs Korpershoek <mkorpershoek@kernel.org>
---
 include/linux/usb/phy.h | 57 +++++++++++++++++++++++++++++++++++++++++
 1 file changed, 57 insertions(+)

diff --git a/include/linux/usb/phy.h b/include/linux/usb/phy.h
index 14b2c7eb2e63..5c83f17dfc4a 100644
--- a/include/linux/usb/phy.h
+++ b/include/linux/usb/phy.h
@@ -21,6 +21,13 @@ enum usb_phy_interface {
 	USBPHY_INTERFACE_MODE_HSIC,
 };
 
+/* associate a type with PHY */
+enum usb_phy_type {
+	USB_PHY_TYPE_UNDEFINED,
+	USB_PHY_TYPE_USB2,
+	USB_PHY_TYPE_USB3,
+};
+
 #if CONFIG_IS_ENABLED(DM_USB)
 /**
  * usb_get_phy_mode - Get phy mode for given device_node
@@ -37,4 +44,54 @@ static inline enum usb_phy_interface usb_get_phy_mode(ofnode node)
 }
 #endif
 
+struct usb_phy {
+	struct device		*dev;
+
+	/* initialize/shutdown the phy */
+	int     (*init)(struct usb_phy *phy);
+	void    (*shutdown)(struct usb_phy *phy);
+
+	/* enable/disable VBUS */
+	int     (*set_vbus)(struct usb_phy *phy, int on);
+
+	/* effective for B devices, ignored for A-peripheral */
+	int     (*set_power)(struct usb_phy *phy,
+			     unsigned int mA);
+};
+
+static inline int
+usb_phy_init(struct usb_phy *phy)
+{
+	if (phy && phy->init)
+		return phy->init(phy);
+
+	return 0;
+}
+
+static inline void
+usb_phy_shutdown(struct usb_phy *phy)
+{
+	if (phy && phy->shutdown)
+		phy->shutdown(phy);
+}
+
+static inline int
+usb_phy_set_power(struct usb_phy *phy, unsigned int mA)
+{
+	if (!phy)
+		return 0;
+
+	/* TODO usb_phy_set_charger_current(phy, mA); */
+
+	if (phy->set_power)
+		return phy->set_power(phy, mA);
+
+	return 0;
+}
+
+static inline int
+usb_phy_set_suspend(struct usb_phy *phy, int suspend)
+{
+	return 0;
+}
 #endif /* __LINUX_USB_PHY_H */
-- 
2.53.0

