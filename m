Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9023E606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 13:34:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ytqPjxg0;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SCKQeFpr
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 75AD0411B7;
	Thu, 17 Dec 2026 13:34:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bnjr-EsfB3eG; Thu, 17 Dec 2026 13:34:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A6C6A41224
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797514448;
	b=VKnUa3Ma3XhrewtCAyKfjTkD6cTSJC62nhba58UAUJz3nnrMZBpNZil72gdH8cUhAXl7
	 ol7n+PpYHTwNJF2MI7Hg1iFxJxU5D8a6Z3ALmayVGYxEr+zSylxZmqdurBEFgiozevNTB
	 iysu9iVIoYYVVFcXu26K9oyFWVQh+sQx3WDVuKt8OMIjL5jwv4+XL0bwqC0IsGg5SVkeX
	 4O8dvTe9kXoOwU3AFD7WPIJf6y6EH3830/TgwvGZTPoAMdNWanMpg3hrq+Qk9TNDh99Ti
	 v4BbXIQI6qKdDrpUJkKmCbsQ888vfjNCBCGHTPgQoLn2yb0PXV8t3ReBLfPEy9p0nbw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797514448;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=8JuCcYow8eAPrrKaMSzGEi+DY5kLpzfBcX55EQGvLb4=;
	b=eUV5lD0hfXa2kVpRkjpc9IIZXmCuGEon6EIkVBEa1RYPWxG4yHPOiCGZH/Lnuoux3nib
	 tIyvUr2nQXiHjPkVFsYWtNqmK6M5YmABfo+INrWCTTZK+U6CULd+uucX3fEyakYbUDEit
	 2OgrGj9YQ8qIQQONl2q2I2J1t//myHn8YBUjRrYMB06S66Mkw/ISl8QbFc4ARbf65mbhn
	 i9pzFxTbwYTVxd4gVRdD3VjKqrgaAEA44V5+1cgI9wk9CTDHsCFUIsuLrRn3+z4bujSLQ
	 n/WZVXfTyzG9X+UCQlf4uD50fqN8hgihGp795LN7QG6A1LJIEuSvNYEYm02d0UkkxuQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797514448;
	bh=8JuCcYow8eAPrrKaMSzGEi+DY5kLpzfBcX55EQGvLb4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=ytqPjxg073OBb0e86LKqow+MimaHRhkvhgwuNEOjN4tBI4m/N9U39LDX/4y/6crZ2
	 e+e7KYMK5pTV4AK6h0u1jfYLKEAG0cPXSjB3wtV1JB1Or1EMlegSOrcAucU+oR4Ulw
	 4uyxdDtyMFsvySJ5Kt3ZZHYhEhdRclGfzTNUmfJ+jtFkkcS/QCjMII8dEGjMwByAIh
	 JFdwP1QbmpS1bspT+iptECRvtFdIqnwoPzazRFxSGFAShKb6iC6IrRvHSaiwn0arjD
	 B7NmV24oJ9SnwGIdqbT7cJGlTbpV++NTVVQq19rKGUrrmGBYBj1rpr/2/WdkRXAUJW
	 ydFQ+nZ+FnUvg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A6C6A41224;
	Thu, 17 Dec 2026 13:34:07 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 15257D3
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 13:02:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id EEFDE82048
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 13:02:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JvqygeUWnQpd for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 13:02:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6AE5082090
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org;
 envelope-from=devnull+gollusciolorenzo.gmail.com@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=SCKQeFpr
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 6AE5082090
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 13:02:49 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 15DF941E80;
 Thu, 17 Dec 2026 13:02:49 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id CF3241F00936;
 Thu, 17 Dec 2026 13:02:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797512568;
 bh=8JuCcYow8eAPrrKaMSzGEi+DY5kLpzfBcX55EQGvLb4=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=SCKQeFpr1ive6vDHUV/SiXv1U0uz9Ft6h5Ptl6FoTB0p7JBOg8fgCx4oSnR3UvnEf
 J92ZhdqZFb+z6nR0iBe9KFzKdG7OteUS/hlsMUoZBpAmgykinbkwlTufBUmdqncgqT
 Ekl/yiE2XypRziXYKb+8xSNZPd6ClyyHtnPcUz+QX6VHzBZyWJSt6Az38t7tY4+Cvz
 JULLBkNey9Y0dvngy5sn+pJjWzPtrqTS+QfLSSUewRBiTGh9QDc7CIucSkyzD8dZ7e
 4blWIj0eAqygovjGD1m3NAJvTcx4NnLN5sY8dzV9k108Giw+QZNJj9TGtzYhCwX6UA
 3eaNuV+/Y/B5g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 5837154C92;
 Thu, 17 Dec 2026 13:02:47 +0000 (UTC)
From: Lorenzo Golluscio via B4 Relay
 <devnull+gollusciolorenzo.gmail.com@kernel.org>
Date: Thu, 17 Dec 2026 14:02:43 +0100
Subject: [PATCH v2 8/8] configs: qcom_defconfig: enable SM8750 SoC drivers
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261217-qcom-sm8750-support-v2-8-c3270d36bfa4@gmail.com>
References: <20261217-qcom-sm8750-support-v2-0-c3270d36bfa4@gmail.com>
In-Reply-To: <20261217-qcom-sm8750-support-v2-0-c3270d36bfa4@gmail.com>
To: Sumit Garg <sumit.garg@kernel.org>, u-boot@lists.u-boot-project.org, 
 u-boot-qcom@groups.io
Cc: Tom Rini <trini@konsulko.com>, Lukasz Majewski <lukma@nabladev.com>, 
 Casey Connolly <casey.connolly@linaro.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Marek Vasut <marek.vasut+usb@mailbox.org>, 
 Sumit Garg <sumit.garg@oss.qualcomm.com>, Linus Walleij <linusw@kernel.org>, 
 Lorenzo Golluscio <gollusciolorenzo@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797512562; l=1333;
 i=gollusciolorenzo@gmail.com; s=default; h=from:subject:message-id;
 bh=8tcgIsEBIC9+GsSrx1+ChhWsJfDunvVaHL6/2WWqpa4=;
 b=linnYzU4tcyLjSJwxb4TqyBhXjP5gq5sfGvXDfiR2KZAEFHXdC+RPRM29gr+XH7twLQx7nOis
 mKZ6fuo3Y7sARLxAED5XOHrkIQJbR7OKaiU0Ioi+z7LanRhB7KhmDw4
X-Developer-Key: i=gollusciolorenzo@gmail.com; a=ed25519;
 pk=vjvEHm9EM/iCs/65F4jmg3XrFaZZvYGvZQRkjy5izFE=
X-Endpoint-Received: by B4 Relay for gollusciolorenzo@gmail.com/default
 with auth_id=1767
X-Original-From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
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
Reply-To: gollusciolorenzo@gmail.com
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>

Enable the SM8750 clock, M31 eUSB2 PHY, and RPMh interconnect drivers in
the generic Qualcomm defconfig (PINCTRL_QCOM_SM8750 is enabled
automatically via PINCTRL_QCOM_GENERIC).

Signed-off-by: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>
---
Changes in v2:
- No code changes. Add Sumit Garg's Reviewed-by.
---
 configs/qcom_defconfig | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/configs/qcom_defconfig b/configs/qcom_defconfig
index db399d92..eac76c49 100644
--- a/configs/qcom_defconfig
+++ b/configs/qcom_defconfig
@@ -70,6 +70,7 @@ CONFIG_CLK_QCOM_SM8150=y
 CONFIG_CLK_QCOM_SM8250=y
 CONFIG_CLK_QCOM_SM8550=y
 CONFIG_CLK_QCOM_SM8650=y
+CONFIG_CLK_QCOM_SM8750=y
 CONFIG_CLK_QCOM_SC7180=y
 CONFIG_CLK_QCOM_SC7280=y
 CONFIG_CLK_QCOM_X1E80100=y
@@ -93,6 +94,7 @@ CONFIG_INTERCONNECT=y
 CONFIG_INTERCONNECT_QCOM_RPMH=y
 CONFIG_INTERCONNECT_QCOM_SC7280=y
 CONFIG_INTERCONNECT_QCOM_SM8650=y
+CONFIG_INTERCONNECT_QCOM_SM8750=y
 CONFIG_IOMMU=y
 CONFIG_QCOM_HYP_SMMU=y
 CONFIG_MISC=y
@@ -116,6 +118,7 @@ CONFIG_PHY_QCOM_QMP_UFS=y
 CONFIG_PHY_QCOM_QUSB2=y
 CONFIG_PHY_QCOM_USB_SNPS_FEMTO_V2=y
 CONFIG_PHY_QCOM_SNPS_EUSB2=y
+CONFIG_PHY_QCOM_M31_EUSB2=y
 CONFIG_PINCTRL=y
 CONFIG_PINCONF=y
 CONFIG_PINCTRL_QCOM_GENERIC=y

-- 
2.56.1


