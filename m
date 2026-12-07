Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0CC6606A31D
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 17:10:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ba9WQixy;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=an3gkhJ+
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 53FA5407F8;
	Mon,  7 Dec 2026 17:10:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9_qinU6apZnq; Mon,  7 Dec 2026 17:10:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D1059407D6
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796663452;
	b=pBu4yKSgF+K5ix9d9FolSMY2TNVFECe0a/lsZB1ynkzJRqwEwZigDpYsg9PQaQvnMqQ8
	 hxx9sHzjHm+iiF90jXIT+z9TENcIrE+L0XjB+BDDyJ7VuscF50tYxH3qvGptCZN/w+Dtg
	 q8CD3aGPYxfgOVZLpchwaWBGHtYNjCZnxpuCNNIBQz5XLRpCqSloLOEuJAHhOeJzEkd0d
	 9x7v7x2JEEcYe1LVe/0U/FWcVM0x+BlIyPCl6WuXfstz6QeYLWr1YV4aIaXhJ5gjvrf/C
	 /l586br3FFpWfxzlDptxqLiJy97F4FVOlwfvan3aCpIiWCSUSZR31QOsR24f2I2KyjQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796663452;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=jjI3I/UCnaCktGAyn8/R+LRNKx9L4il2GsclMH2JDm0=;
	b=IjvGqvXrh7IALrnpmvcFe1V+KdZT677NNQoiXPtY18KXY5uoldnY4j9jRvjp08EbV+Cn
	 Us5U/wJAr3Qk2rMr8zO98eyGHvgtdn5qAOb69IZ+NY1iskmK9gXVD9Pcx2rqVPD1QlEI8
	 UaUV/Y72IFVxLX51nT7wM3uOXK1DZsK2bQWdjszA8OLW62vnLd0pHDNOrAu9G0o9N1IJZ
	 MJLU5JIqDEzErdpuLqk+0CsUgi/relSBxxAB1buhcZ0KVzMm2Jlr9mOPbCdWFkp78cZ2y
	 oySI9JrpI1vpkCVIqD0eu9LUCq39gdZdK0rliGDDgD5Pb6FZilkTjkasZzE9zO3P0KQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796663452;
	bh=jjI3I/UCnaCktGAyn8/R+LRNKx9L4il2GsclMH2JDm0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ba9WQixyWi5NbEAQ/IOqYPhjXXNrG5Viv2Y8ALsnlAEjRCGEPpTYP0oBGK/Rz+XGY
	 X0aWmcCRd9nXCorNxQ8LaeZw+Ki55C0bp9n7jmTtKw7M2j4rK9QhEjahL4dXcQ3QcF
	 u33TXV1Rdw9hI/py/Ct5dqOuu2i4APz4ovoN2/9YH8K7j3DkZ78GOX+Wsf20KkQX/u
	 Ii2AHfOtO6gKJdHoKurODuUif0TTsS8SMwF+NZIhQqcrmX+piLxd4Efu44Bv5lqd3K
	 kL9CAQk+DHlEcyxlKNyspL8g0Mo8rIer/N3ZllDl0qnvIKgbpXCa/IEJKed4+jh1Tz
	 vsSmlnCYKkdGw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D1059407D6;
	Mon,  7 Dec 2026 17:10:51 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id A1F22158
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 17:10:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 93C9C4010C
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 17:10:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id C64SbIehg4eX for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 17:10:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org A614140085
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::335"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::335; helo=mail-wm1-x335.google.com;
 envelope-from=mehmet.fide@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=an3gkhJ+
Received: from mail-wm1-x335.google.com (mail-wm1-x335.google.com
 [IPv6:2a00:1450:4864:20::335])
 by smtp2.osuosl.org (Postfix) with ESMTPS id A614140085
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 17:10:41 +0000 (UTC)
Received: by mail-wm1-x335.google.com with SMTP id
 5b1f17b1804b1-4bb61185057so20583635e9.1
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 09:10:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796663440; x=1797268240;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jjI3I/UCnaCktGAyn8/R+LRNKx9L4il2GsclMH2JDm0=;
 b=an3gkhJ+pWjn7JX9lPO5i5EbRol7+hQRopPlgNSHug2EKGTozGPQrBRbGHfmpnNdzj
 5y4jQtifnVda/iiuiXPRA9FeJPDIJwj+iy+eNzwYQkXdD9S/lO0oMWsDJUmFCiDrq7OX
 RNVTGVendJGuDRmNK/uQNmMTgq6NxyPbst/TLR7asEtYJuhFxoE0L7pdWKJAxh734fQP
 x5P8PbRdqSDBz2NU64HpZLcdGj+P9/nPLUSrP73RmzNHE6wO7G3aX7/5sXDAdFP6koI5
 fUyNWoeaJV19+u7Lyrl7sLE/xOqAvp4QZ/Q0yB0j93smf6qcbptzBUf6YH3vS6utwAKD
 NWdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796663440; x=1797268240;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=jjI3I/UCnaCktGAyn8/R+LRNKx9L4il2GsclMH2JDm0=;
 b=uJNz9wZNI03/WJFPxnbP0C4lWiCI1j1Pl7Cs5/iJKyxKOA6zCoGnwzVrGmZJvJyZRC
 agMp6G6frQ2XAyDcXAi3BY93voGGdUEDseztlyevB61cRDxPaoYeKBrTcmwYuKhdjgkw
 /YbF5xDAqmngAxNxu174pXWZdU7t3BXMErxv4RCIGlaOls8UipJKQ5WIcjqOAjO7nCpA
 McqR8Y0eZgfdiXV5yPp7aA8cm/y/I1IJGkHKfNoT4iMqyHs0PPTYei6/sWKaYaEBd23u
 +1lFUsZSotZc/VveFxD0DaGa+Jg37vAExBhmENtgcMS77x4hSGQN8IzHeLOQ646YznyT
 iSKQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEI95RtIJC7bLgkoCh4/hOBF27/ZXwQS7DaStEgOcWea9QT0MstexrrHwgPMOhiTQECyiNMTrM=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z/aGQREm1OF3+vTDUsC3FIicGBUoEgA/UraYo9z/N0tR0GX6I2m
 0RogSIp5tLLlt15W18jMHYaqP2yYWP4dJZbQ2uXhX0QtKlqlPSfMbfv8
X-Gm-Gg: AZFdTZfCrVmilWzXb7Hhj2uWJcmXQcapXiOk2bgF+CtpTKnJ1JJuluImSTOqjeipaTi
 ezjYecVEQbcCkUd/o6VGuLXs8lF0A4S76cloaH8n4a2Dj4xC3GpWaWhpysuHx7d4mcrS2+4mxhL
 OS1UcmiNhB/PvBISyaH8dVVaRTQyMsv/KigoJ9CKmB7Cb0liWiKx/UODAl+Q44jrqFzwqV0IIj7
 AxT/Cz6hegTixV1LVlV1iVRc8uu8HMpF8BJxXkjNs+kttMcsRimo7ZLnAc36KuwBkoWv2ZPR/BZ
 4jIBEgzSM99TPRhCtLjCp/0t8tuhvdeV3Xx1/gBxwlIQwOEtsbIMaWgPH7UdvJsXSgsWp7Bmcsb
 2OI4jPwVETMQGe9Vp8MEzRssWob97nAy7aKYJO2mTee5ehljUnOxmJklYZ5soHeeqtR56YPNji4
 IczQn5QEXH/Dgm2i4Rw0vQMiqGnH5Q1bX1g+07y7jeaAhV8JeMjyG3MP7QGQS2FWjoWLWjk/VvJ
 uk88Of2G2+OfvqErXWdN2kVspo0Dj0os+uVj9NOXZJ/R8QFfDUoNbDVBBy9qrUoMA2naRrujzZS
 IY9nNGR8vBKQSs4dXjdj
X-Received: by 2002:a05:600c:3e07:b0:4bb:6ac0:6dc1 with SMTP id
 5b1f17b1804b1-4bbeb6eedf1mr211438945e9.2.1796663439759; 
 Mon, 07 Dec 2026 09:10:39 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc06aac323sm4642815e9.0.2026.12.07.09.10.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 09:10:39 -0800 (PST)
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
Subject: [PATCH v3 8/9] usb: ehci-vf: enable the controller clock
Date: Mon,  7 Dec 2026 18:10:28 +0100
Message-ID: <20261207171029.3605814-9-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261207171029.3605814-1-mehmet.fide@gmail.com>
References: <20261207171029.3605814-1-mehmet.fide@gmail.com>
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

The controller clock is on only because the board code ungates it.
Enable it in the driver, before the controller is touched.

Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 drivers/usb/host/ehci-vf.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/host/ehci-vf.c b/drivers/usb/host/ehci-vf.c
index c82ce137ba2..08fc1cf51c5 100644
--- a/drivers/usb/host/ehci-vf.c
+++ b/drivers/usb/host/ehci-vf.c
@@ -43,6 +43,7 @@ struct ehci_vf_priv_data {
 	void __iomem *misc_addr;
 	struct udevice *dev;
 	struct udevice *vbus_supply;
+	struct clk clk;
 	struct clk phy_clk;
 };
 
@@ -141,6 +142,10 @@ static int vf_usb_of_to_plat(struct udevice *dev)
 	if (ret)
 		return ret;
 
+	ret = clk_get_by_index(dev, 0, &priv->clk);
+	if (ret)
+		return ret;
+
 	priv->ehci = dev_read_addr_ptr(dev);
 	priv->dr_mode = usb_get_dr_mode(dev_ofnode(dev));
 	/* Handle legacy DTs without dr_mode property, fall back to host */
@@ -234,10 +239,14 @@ static int ehci_usb_probe(struct udevice *dev)
 		}
 	}
 
-	ret = clk_enable(&priv->phy_clk);
+	ret = clk_enable(&priv->clk);
 	if (ret)
 		goto err_gpio;
 
+	ret = clk_enable(&priv->phy_clk);
+	if (ret)
+		goto err_clk;
+
 	ehci_vf_common_init(priv);
 
 	if (priv->init_type != plat->init_type) {
@@ -265,6 +274,8 @@ static int ehci_usb_probe(struct udevice *dev)
 
 err_phy_clk:
 	clk_disable(&priv->phy_clk);
+err_clk:
+	clk_disable(&priv->clk);
 err_gpio:
 	if (dm_gpio_is_valid(&priv->cdet_gpio))
 		dm_gpio_free(dev, &priv->cdet_gpio);
@@ -289,6 +300,7 @@ static int ehci_usb_remove(struct udevice *dev)
 	ehci_deregister(dev);
 
 	clk_disable(&priv->phy_clk);
+	clk_disable(&priv->clk);
 
 	return 0;
 }
-- 
2.56.0

