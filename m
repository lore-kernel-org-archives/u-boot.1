Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D462F606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 08:14:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=1NAcRWJp;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BN3Sk58v
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id ADC3A60EB8;
	Thu, 17 Dec 2026 08:14:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BFob9jxxNp8b; Thu, 17 Dec 2026 08:14:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0AF1E60B62
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797495281;
	b=XYX146WsjHRVX1NJuc2WbqdjJTpj8SGhhT/J845peP9/Df9dJGnsxdT61IMy1JBLtOqG
	 rqzGXDfplOKAQHQxphGVbgrQmf+xG9aUu6m4KnBt6E2Le95pgfKs8QThLpFiqgvB4HQKr
	 PtMzl/VscxqZXMENKZOgK85BAaIKchT5JbjCwFuBB+uIY8fgIuYZrWqf21sa+CksxUfTq
	 CL3rPVroKlzaTzr1FZmEOaggl449icgZuWl//2gNG49j/VJcdtLxBG8dD6cqMPLjbWc96
	 ND7m/aDYayt1biB4sEfjsdV5x8sVXW+rgI0pZBnU+VBNXwOrugSwFzOHyAlpCxH0gSA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797495281;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=h7R5oQuXrhYyxFAWVHvV/Buba/vYTSq5IGzMAsI22F0=;
	b=VRFUwwNJpgUHthAiplW5CuRvnw+dsEuSvmS20xWmf2eXUcU3XAbtqKKldaJhC2wwh1yJ
	 8dvrnhzf3EntWzSbl3jPaT/K9l2/h2pewZAaFfKIbXDK9wJO5xZYEPrGFhJ9sfwTisbhG
	 fCD0yoSLvsLRxt5QcUZGT8V6XlAiesTayAZcvp3gHNaF9na//gnMiM0oJtFlFDA1nFrpY
	 u/AMId9fkLD+GxjmCCqqQxSUQX8Om+EpUCBqNrhaupkMGX2MEiED4liF39Dv9uFKcJm0e
	 j37a6nmWeuLa7tUSUw7slzm4Cs7SlJ6Vmxazl5skw6baj6IKeE1lKJ1qjI54zhCOWVA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797495281;
	bh=h7R5oQuXrhYyxFAWVHvV/Buba/vYTSq5IGzMAsI22F0=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=1NAcRWJpmg9uIGvbhqjCwJFm+uvd80nsUZjdCJ9anxR7Bswni5qz/kVQoyv7Eqcsb
	 syz3jKFvwVdH6LB7a/9Neh6RIYD8onUj4q8JnbGNgJyf58S0eqc10PYeFyoEJ+SIjF
	 kUcTxt4G6Bex3hJsXkqtRhAvOojxw4lXN/AzavIkWAXduMOzxU2tQ1pxiAXvG2AAVp
	 Q0uco2tSfuYKTxiv4FQgX9pwauSGey+at0aNzD7eA/eWc4GD2Don7RUR9dIZI9WU4g
	 FSM0gKyUoCyy3rKF5QFMSbOW2nHW4ZSbdgQycMZtaFoSW/Llxf0KaSslOfdKxvhWit
	 DFr2aTWUagj2w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0AF1E60B62;
	Thu, 17 Dec 2026 08:14:41 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id B81EF111
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:14:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 9DC9D4042B
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:14:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lK9FSeX9tjwy for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 08:14:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 0C015400BA
Authentication-Results: smtp2.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=sumit.garg@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=BN3Sk58v
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 0C015400BA
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:14:38 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 6C95760D10;
 Thu, 17 Dec 2026 08:14:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A4C401F00936;
 Thu, 17 Dec 2026 08:14:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797495277;
 bh=h7R5oQuXrhYyxFAWVHvV/Buba/vYTSq5IGzMAsI22F0=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=BN3Sk58vli7Ty2Nt3YNHSdcv7H5/CZZ/kStTFQkJuQ8E1yLKQpGg9Cq+UdObsB0V8
 SNn/YWbO4hcX+dkZezgUhIu9HufCDlHDh2mF3NUwD6Dd3Ire6x3uPUl6YJNAkB0cjB
 90qD5hYkMWCs/SkWxHBMwjpjqmtN4+11rHNENC2RA0HABaNbwe02UfeiZ2RrPXifaw
 ReaCRtMOVFkhraMsi4Sasg0reCI0AwJKjcvPEMd3/4j5UZOjfE9Jor6t67wNnkyXXa
 e6lZWLQlaglut6ekPn7M9FV5HG7kiIbhhT+MxAbQiPWWx/ubHZ+1h1Kb6fdABjZkvR
 vhKrkvi6j6xrA==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 5/5] configs: qcom_defconfig: Enable the PMIC Type-C
 port driver
From: Sumit Garg <sumit.garg@kernel.org>
To: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Cc: u-boot@lists.u-boot-project.org, Sumit Garg <sumit.garg@kernel.org>, 
 u-boot-qcom@groups.io, Sebastian Reichel <sebastian.reichel@collabora.com>, 
 Marek Vasut <marek.vasut+usb@mailbox.org>, Tom Rini <trini@konsulko.com>, 
 Peng Fan <peng.fan@nxp.com>, Casey Connolly <casey.connolly@linaro.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Neha Malcom Francis <n-francis@ti.com>, 
 Siddharth Vadapalli <s-vadapalli@ti.com>, Anshul Dalal <anshuld@ti.com>, 
 Yixun Lan <dlan@kernel.org>, 
 Stefan Eichenberger <stefan.eichenberger@toradex.com>, 
 Michael Srba <Michael.Srba@seznam.cz>, 
 Quentin Schulz <quentin.schulz@cherry.de>, 
 Dave Klotz <DaveWK225@protonmail.com>
In-Reply-To: <20261119-qcom-pmic-typec-v1-5-d197e6d7da5a@oss.qualcomm.com>
References: <20261119-qcom-pmic-typec-v1-0-d197e6d7da5a@oss.qualcomm.com>
 <20261119-qcom-pmic-typec-v1-5-d197e6d7da5a@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 13:44:13 +0530
Message-Id: <179749525382.26825.5838079911386937492.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=291;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=8hdRFchXooZfy6D8lmERaCeW8NgxePdDhNzqrgToFJI=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKVZ95S/Za0/6hrc6D8nc/ZTEfm7DhvPfnc8oYX3Q+ye
 YN5C/7u6yhlYRDjYpAVU2RJ/fpt2jahf7WhVid4YOawMoEMYeDiFICJnOhn+Kd7+dP/dNcpGW/C
 Pac6u55cdtX4de/Ma4eb91auUvk/5eRVRoYDgY9Tn75g/LhHsVq6ruji2iUyn3zsihqVd5Y8seX
 encMGAA==
X-Developer-Key: i=sumit.garg@oss.qualcomm.com; a=openpgp;
 fpr=65F5F696B612FE7D553AC80CD41AA3794DEB3C9C
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Enable the TCPM, the Qualcomm PMIC Type-C port driver and the USB VBUS
> regulator it uses.
> 
> Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>

Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>

-Sumit

-- 
Sumit Garg <sumit.garg@oss.qualcomm.com>
