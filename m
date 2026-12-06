Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE898606A322
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 13:15:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=heuIxsHq;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kEyphfdQ
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C4DCC406F0;
	Mon,  7 Dec 2026 13:15:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RLeXdSlYlCo9; Mon,  7 Dec 2026 13:15:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 72F27406F4
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796649308;
	b=UQHE1gZgq0PRHvKOB6Nnn27M2jf5ze29707DtgdTOkdQGOG/yTFOjY/97zqQOeoqB90r
	 8lBXqTGbZ8oXp+A/qhmpbZTl8ZOHVI5KS1WETc1xPIuQO6V+eqP4D7ZryezhicRb1V/H6
	 ByCtMArLfSCwJ0yCPjNMhkq6XLUeBKoz0498iVBijsjH6UtWPs2Adl30kxe8Ba+9+wDiT
	 7cqJTkND+yEUxjPfkNpIulut1YuXx0C4vSP71FmVSTACLuWiPXl8I1GZli6E6tz+I/2i8
	 I9q2Cu2GfqkjGdWBR5RnoF0uNTPn+gi271CBmXFzs31Ym2F6wfSv6ZhcNqYiL4yciZw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796649308;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=xicflV03qROl6SrS9a2VGGfxBoQC09SfBu0UdpGqZec=;
	b=ocT6J76Yy6AFmSQGpqRMihCsMehzCNq18+cb20VrI1txsNkooSu9BsxfEf9qVE5DnDmY
	 zQq5lvEtuAVwyZHcuuQaqM+zmGh26IGLvzOsYlO7eGKo8Vw7bfMLI+JnOHxvjhHo7R9C1
	 LrKSrKKrN3PaiFUu5qLMXtq6CmT8foNtoc6MFaLbdogh+M7SgqNaHSzSKUTebGGmEeFT8
	 vhdVNYGc5eJIO6Llv7F/CBCOTpoI4v788CpfR/bbiZj3UdyAmxC0staazjpWX/wxuyiJc
	 g0covGoepkAk7EVbRhvgPknlsb3Z5sgew8uF/lU9RnsL/Yf+n+a4CvahvRwJ7xktWnA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796649308;
	bh=xicflV03qROl6SrS9a2VGGfxBoQC09SfBu0UdpGqZec=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=heuIxsHqa6T4NsxiDEti/89bA+/ikMm1vwV+CZLQORYC6YiZMjQKhL2ssasgibd/N
	 SAm7Tq3HNnDd4vFjJOM6m6PNaonSd1UapZFtEO09Yk2W1AbAMuEhSTllfk4X5ygwrN
	 8AszOH4UdlX4vufqWvD7twfKAG49M4iDahqFaYRIb2uQE0KB0MQNILjoPN5z58oh4k
	 fAjGeDELcfRbR3g+4IAKFpucP0zuWedgmFaqQnCCswbYzCMHkURdYOcW6nME7WT1+S
	 dfXFh/+yVI7VPmBWC6e1Ax+/pA7Qxw2apARgG4NbM+/VVxa7CVeC/AqSn77LyreaaQ
	 w7qFBXYcMTyyQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 72F27406F4;
	Mon,  7 Dec 2026 13:15:08 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 0AC047AA
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 19:29:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id E516340079
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 19:29:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fkHCf6JlAjfO for <u-boot@lists.u-boot-project.org>;
 Sun,  6 Dec 2026 19:29:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 5F48540116
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org;
 envelope-from=devnull+gollusciolorenzo.gmail.com@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=kEyphfdQ
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 5F48540116
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 19:29:01 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id C962844DB1;
 Sun,  6 Dec 2026 19:29:01 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 9A3621F00A12;
 Sun,  6 Dec 2026 19:29:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796585341;
 bh=xicflV03qROl6SrS9a2VGGfxBoQC09SfBu0UdpGqZec=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=kEyphfdQ99x65VLrZK9zWmTWm4IhsYzfCz6n6lqYdqBu3YaEZ6FAtaJ+asx4c7vbc
 9hyBxQzNwlDuI8zt874SJEzAzapkCQ9tltgNdLvqgc70RSnsDeMuzoBSUa18uSCyWB
 cKsSBhiVAb8ZTrvaseLDcg1R5kM92BbAMx97F9VrqdHTKUR1jP59eGX+sVMmy4KYdk
 Lp1ev1xWEgyY8iWR2d3P+3WB/zzJoc+/kfQDO6MqLTOt1FFHokzAO/tCNZeyeMkWRy
 e6sbhP+B5ZDDmMuIkYJIV1A9EHCmPorf+WYqT2kMaiAG5PXO0piozo6CaPcmYGqaT2
 Jf9ibfPCwr/Kg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 286C35089E;
 Sun,  6 Dec 2026 19:29:00 +0000 (UTC)
From: Lorenzo Golluscio via B4 Relay
 <devnull+gollusciolorenzo.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 20:18:12 +0100
Subject: [PATCH 6/6] configs: qcom_defconfig: enable SM8750 SoC drivers
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261206-qcom-sm8750-support-v1-6-097c8842f1c5@gmail.com>
References: <20261206-qcom-sm8750-support-v1-0-097c8842f1c5@gmail.com>
In-Reply-To: <20261206-qcom-sm8750-support-v1-0-097c8842f1c5@gmail.com>
To: Sumit Garg <sumit.garg@kernel.org>, u-boot@lists.u-boot-project.org, 
 u-boot-qcom@groups.io
Cc: Tom Rini <trini@konsulko.com>, Lukasz Majewski <lukma@nabladev.com>, 
 Casey Connolly <casey.connolly@linaro.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Marek Vasut <marek.vasut+usb@mailbox.org>, 
 Lorenzo Golluscio <gollusciolorenzo@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796585337; l=1207;
 i=gollusciolorenzo@gmail.com; s=default; h=from:subject:message-id;
 bh=v8I13xYbJrP+xP0AGVyb7Ly3Nv01sq3pxS2mN/0IcEs=;
 b=yadexLJF9NZxvwNSRDESoi94Ia+nhOFHMvwJ+/P+sjs6ncEJc4W137kjz+klXD89l1JKwdanA
 cji/5t6Ag0cAmJKq6HevmTGnoZruS6LEHEVya0PhIHG4VHyvrupJ0SR
X-Developer-Key: i=gollusciolorenzo@gmail.com; a=ed25519;
 pk=vjvEHm9EM/iCs/65F4jmg3XrFaZZvYGvZQRkjy5izFE=
X-Endpoint-Received: by B4 Relay for gollusciolorenzo@gmail.com/default
 with auth_id=1767
X-Original-From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
Content-Transfer-Encoding: 7bit
X-Mailman-Approved-At: Mon, 07 Dec 2026 13:14:56 +0000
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>

Enable the SM8750 clock, M31 eUSB2 PHY, and RPMh interconnect drivers in
the generic Qualcomm defconfig (PINCTRL_QCOM_SM8750 is enabled
automatically via PINCTRL_QCOM_GENERIC).

Signed-off-by: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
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


