Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 083FA606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 13:33:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=RwmItm6a;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CehuWrPH
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D0AD382229;
	Thu, 17 Dec 2026 13:33:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5_Ekce2MPKJ4; Thu, 17 Dec 2026 13:33:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A2F99822BA
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797514411;
	b=nrlMv6++qz6PvMt90kaUs7ruwSztoSHWfF5dRgR+VqVWu5SLOT/I/+vx7f4Ulb68h2MO
	 62mCGDkbI2EiVDYUxjq3eTOVYiglwkHJE8FxbRzAOIF6hY+qyZ+YphZGObX8sl983Eirc
	 mfPNsB4M5leAoc3EY9bFKu4p1Ipd5AeTn7HTMLTebtBd401B3BlF86xLwIFweYqaLs2wk
	 pQEHttG48J2114Z144nofJ7DPItPWlD6HlxqUzJABavKNxT7t+m+6sPS14aNOvLUpotgg
	 tlVvuWF4djwl6VzQL1kFaDSQBeAId6n/42G0x2tYFa3fcF5HaraxzJ/OnxZATokdWRg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797514411;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=JWrMF0+6Ca1hAxrFXDx1S5t8aPEZOaDjwGx/VPzigMs=;
	b=Wa353DPWNxySRJ4G2Q6N+B6RqWNhS1sBv7x33yPoSGNdUpx0ocvGfwm+9leHDDYs93SV
	 JiKCNbvSTrAp9uCqEL3PPQVKSLIL6DhBVovlJYdC8OGUW7vjO6sbGZIwXG3L4VQdZomCA
	 wpPhIjXWPlA/9J7wLr1ddkBREko5Wu09S6mykoa5h/s6+pOEKQLWVjzp7+DQKheVYfjzM
	 EEAlxmNJusPNT+XPq3SDSHR8JiqxMUi8fy2WTGj1kiuR0lirIGhb4ixAJqety/IfsOYrq
	 8FcttsHOcPhqoaACjs2N6edfT3U/typ+oO1W9WAP0+G14+VfQZtB1Y1oDMy7hs5d3Kw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797514411;
	bh=JWrMF0+6Ca1hAxrFXDx1S5t8aPEZOaDjwGx/VPzigMs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=RwmItm6adC1567/6KU2AI4W7ARFLYg2ZZqFbi4Svj0Ca2v1JJu35WQLYXX5rL0z9+
	 gYhfHUyf/4IOJKGF/DwS4j4OsI2LQOjsUaUBu/AFYSPQT4qlMujL9DkNqK0x0iIv2+
	 3kRGuo/bDIgdoEOaDNXB/ZJpGva7BqTNcSFa+CZ3A/fw1maSDbdIo2HjPZhKGga+0R
	 CqlagwAlcO/qcnurG7HW0iO6wSmVFMXBg93fqMEPgPRLf6JT9AajNFJjcCNqJRoHGp
	 JD+tb1mIQdUPMonE2k/Cg8yI8nq0bKnGmjSci8WEWJMnzHtx6a6ABdUeQqzuqtsXUg
	 z9ZV0PYOa3cPw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A2F99822BA;
	Thu, 17 Dec 2026 13:33:31 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id D97ACD3
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 11:03:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id C7AE540C58
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 11:03:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nXiGWEThPXO9 for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 11:03:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 13A1F40BF7
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org;
 envelope-from=devnull+me.fromdisposition.org@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=CehuWrPH
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 13A1F40BF7
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 11:03:17 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 18CAF42482;
 Thu, 17 Dec 2026 11:03:17 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 3EC1C1F01565;
 Thu, 17 Dec 2026 11:03:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797505396;
 bh=JWrMF0+6Ca1hAxrFXDx1S5t8aPEZOaDjwGx/VPzigMs=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=CehuWrPH9DTjlldDz7/ZDqeP/+hCq0zBkmQk1sdpSRC/RkxhbH5QQYUthRijVv3qm
 E3Mg9XbdjCNUPwcJjeIXq6nxMNGTOTUMjErdH6bi5jX4/v6HZ52b9LpB/u8o4Yl4Xd
 V/HBQd6a3+E4E3pOuIjdQsRz8aId8pFry3gdRoyJaiNKQFt4ekvINK6a0B7uOYYNNa
 q0FaMeIJtMh1NHDhnXIE5jI4gmzHkOsSAmQNxcfIr2DMC8u45kRkthDOtu1wYA6MHq
 unP836qY+adbFvIXyI36hvFJkjnoC0E9AuaYVds/UigT4AGYjTHABNrfauIiUuVInO
 K1iXO+25ClLbQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id C3FCA54BE1;
 Thu, 17 Dec 2026 11:03:15 +0000 (UTC)
From: Demeter Barna via B4 Relay <devnull+me.fromdisposition.org@kernel.org>
Date: Thu, 17 Dec 2026 11:03:11 +0000
Subject: [PATCH v2 4/8] gpio: qcom_spmi_gpio: add qcom,pm8350-gpio
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261217-sm8350-support-v2-4-a373a674ff46@fromdisposition.org>
References: <20261217-sm8350-support-v2-0-a373a674ff46@fromdisposition.org>
In-Reply-To: <20261217-sm8350-support-v2-0-a373a674ff46@fromdisposition.org>
To: Sumit Garg <sumit.garg@kernel.org>, u-boot@lists.u-boot-project.org, 
 u-boot-qcom@groups.io
Cc: Tom Rini <trini@konsulko.com>, Lukasz Majewski <lukma@nabladev.com>, 
 Casey Connolly <casey.connolly@linaro.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>, 
 Biswapriyo Nath <nathbappai@gmail.com>, 
 Vitalii Skorkin <nikroks@mainlining.org>, 
 Erikas Bitovtas <xerikasxx@gmail.com>, Johan Jonker <jbx6244@gmail.com>, 
 Petr Hodina <petr.hodina@protonmail.com>, 
 Marek Vasut <marek.vasut+renesas@mailbox.org>, 
 Jaehoon Chung <jh80.chung@samsung.com>, Peng Fan <peng.fan@nxp.com>, 
 Federico Amedeo Izzo <federico@izzo.pro>, 
 Michael Srba <Michael.Srba@seznam.cz>, 
 Quentin Schulz <quentin.schulz@cherry.de>, David Heidelberg <david@ixit.cz>, 
 Linus Walleij <linusw@kernel.org>, Demeter Barna <me@fromdisposition.org>, 
 Sumit Garg <sumit.garg@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797505403; l=892;
 i=me@fromdisposition.org; s=20261012; h=from:subject:message-id;
 bh=x+y91Yc1AUQ9HVqY/PNJQjN0HBjLrFixiRTsYYBTY5I=;
 b=bCXhDqpQXQjhui4L7avyvPlYVgLOyQfhauOqDCx5k8cLJQKhi3WZU9IAkekpqZ9z5ZS56WvEQ
 8Dw5OFhKzopB/Xz+CDPuJ6KLX9EqH2+Mhj8kOjGUHsswLvvFP9sSUZO
X-Developer-Key: i=me@fromdisposition.org; a=ed25519;
 pk=S0QFlGq1BQEaAtPPdAH8YKEOXMeRuSkTgctXuvtU+1Y=
X-Endpoint-Received: by B4 Relay for me@fromdisposition.org/20261012 with
 auth_id=1163
X-Original-From: Demeter Barna <me@fromdisposition.org>
Content-Transfer-Encoding: 7bit
X-Mailman-Approved-At: Thu, 17 Dec 2026 13:32:37 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
Reply-To: me@fromdisposition.org
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Demeter Barna <me@fromdisposition.org>

PM8350 has the same GPIO block as the other PMICs of the family.

The Razer Edge 5G wires its Volume Up key to one of its pins.

Signed-off-by: Demeter Barna <me@fromdisposition.org>
Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>
---
 drivers/gpio/qcom_spmi_gpio.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpio/qcom_spmi_gpio.c b/drivers/gpio/qcom_spmi_gpio.c
index d06b9a4b..0254d7de 100644
--- a/drivers/gpio/qcom_spmi_gpio.c
+++ b/drivers/gpio/qcom_spmi_gpio.c
@@ -749,6 +749,7 @@ static const struct udevice_id qcom_spmi_pmic_gpio_ids[] = {
 	{ .compatible = "qcom,pm7325-gpio" },
 	{ .compatible = "qcom,pm7550-gpio" },
 	{ .compatible = "qcom,pm8150l-gpio" },
+	{ .compatible = "qcom,pm8350-gpio" },
 	{ .compatible = "qcom,pm8550-gpio" },
 	{ .compatible = "qcom,pm8550b-gpio" },
 	{ .compatible = "qcom,pm8550ve-gpio" },

-- 
2.53.0


