Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B25D606A680
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 08:49:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=bz5NLhVH;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZaIfEXYS
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 12E0F60B5D;
	Thu, 17 Dec 2026 08:49:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AYEhRaML_KxQ; Thu, 17 Dec 2026 08:49:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 771C560B9D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797497392;
	b=IyPVRrTj8z9Fe2qp/pdgAMSd62cW5k/3QD9RKXW482C4+sVqzWKZocqaqrdK9xCtW9sR
	 buLQnP2L0YrT91J/dXX/mLCDf7IKQk96ReKvNTyWloAi0UC37GbVwdU79l+Xw85p6sbRK
	 4v++iyFLB//9UAauKaojFP888C9GSpvfN0MyREU9DCWbx0oRjQ7OQag3NW+dgXBIycPum
	 nGiZFNDSsnzUE5rUAF+6xoOij/etsCTPY1OzhyGTunzWtR+2YuMoI152JjSpzxNMPUDMl
	 MQMrBqN0cZH2PfZR8kpObURUaLCrfUSj+ZGT0/f/ENPc0OP8WBkiLP7nqQs7B3LDwFA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797497392;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=t7xDGS/E8Oc1huwUa1pPrFH/nGqNmh6WXLmnQF3VIfU=;
	b=c6wij+rAMoyI/nxqfpK82gxkAPjbJlM2ijcAfgd3FpfzaOSjH3RKtjirfE4kTbOtvLYT
	 idTNvCumSvXXiH9kIewaZI++3IQbSOO/vtykr066fBXejhqnayLbpfcyUUyHhufcIcHdN
	 +rh0AVHleg7DVD9MUUSxaMsJ1OkUaDsqb0YgPyQzHuzjG9WmxKhEpj65+7ePyq90rNU5G
	 kJ8WOX8iwwXvoUT2gxwVPCkY9xixRpx2VDRQXxl99M+N4UWsBaAhE7mBJI9LmvMo2nTdS
	 J2Ig4eM/1VzWUNu+vNVJlKCiIhtPxDx5XjEtY6QNg+8eGbqqri0frCCqpKnc/ecY7dw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797497392;
	bh=t7xDGS/E8Oc1huwUa1pPrFH/nGqNmh6WXLmnQF3VIfU=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=bz5NLhVHD5ayqMIXhSeDHgr0flalnSU0uid3gHIGA25POaNowbGg6N+L4iagDPPLd
	 ygFNTPWqMoyG+R9Y9DPys0OeH4Mq06Qb59IqnFwgHyskOtqJW2dQSp8ZSXjJU+U/BN
	 2LiHSgWaoAaPtmyLQgiCvUXXq0mIgvCg5FCD6Tu3BHPf0pXTcE3vwsa2fqndvBy3y6
	 FnqAyngdI/Taes1qG9ajamiSl3ix8tztDXKNnVqIQWHSP0gzTYzOP2Vi8cafmLMsS5
	 xBTsN70b8r6y2x6B+qp7/tH/276qsGkxxq0XgfyncSjz8ueXhmCkPt6NZh+sOygOH1
	 B5rAy7o/lNUbg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 771C560B9D;
	Thu, 17 Dec 2026 08:49:52 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 4CD8A1A6
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:49:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 3EA8D820C2
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:49:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id heWYBbzvb0V4 for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 08:49:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9163981EE2
Authentication-Results: smtp1.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=sumit.garg@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=ZaIfEXYS
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 9163981EE2
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:49:50 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id BF35E44EE0;
 Thu, 17 Dec 2026 08:49:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 49FBC1F00936;
 Thu, 17 Dec 2026 08:49:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797497389;
 bh=t7xDGS/E8Oc1huwUa1pPrFH/nGqNmh6WXLmnQF3VIfU=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=ZaIfEXYSct/CHi9pLt+sQXVJPwMq/wRGGZoxvtAGg4lQ/OVGiyoXjuWwmC1gpjTK+
 kSXc/6kYyx6drzOMerXhywC5dD+3PdSjOo1WyeIwFxVzFX7ESDnPLoCEg6iYoEMM7R
 y8VSrJvaPeiQX5IoLvrB/4kfVOFHxvNWUgL2KfoUqtcCbEKN8E37EkBBT1C40FW+jT
 iTmwXN2he1W0VdQEOHyk3Rg0L8ZF6koTJDkPERwgZzNJZOJlVhKODbi17QvMth4r9E
 kkeKvdZL5QDYK06f7j7Zse7/hTaGvPifmrSc3AJmWylzeqZ7m+iNFkp/eGjVC6Ryfd
 lucpDvTRkx35w==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 7/9] power: regulator: qcom-rpmh: add PM8350 support
From: Sumit Garg <sumit.garg@kernel.org>
To: Demeter Barna <me@fromdisposition.org>
Cc: Sumit Garg <sumit.garg@kernel.org>, u-boot@lists.u-boot-project.org, 
 u-boot-qcom@groups.io, Tom Rini <trini@konsulko.com>, 
 Lukasz Majewski <lukma@nabladev.com>, 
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
 Quentin Schulz <quentin.schulz@cherry.de>, David Heidelberg <david@ixit.cz>
In-Reply-To: <20261114-sm8350-support-v1-7-414271f59474@fromdisposition.org>
References: <20261114-sm8350-support-v1-0-414271f59474@fromdisposition.org>
 <20261114-sm8350-support-v1-7-414271f59474@fromdisposition.org>
Date: Thu, 17 Dec 2026 14:19:00 +0530
Message-Id: <179749734086.26825.11791160630586366302.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=289;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=uYblWO+eV79TnnOLsx40HNzZ7G7w627RqaEKM/C7whk=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKVFzGtX7j1TJDumXsVvxb95JXIr5090eQaS3TXkRvR2
 ZdNL6540FHKwiDGxSArpsiS+vXbtG1C/2pDrU7wwMxhZQIZwsDFKQATmbyC4b/H7uRUhoum107x
 L7szbc75r7vCbCd8nfEwyrY28N72Y3dnMvzhri8UX7fhz4mLRaVLOcR3L55pa/Q3UMDK4erBOq3
 LCVtYAA==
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

> Import the PM8350 regulator list from Linux (tag v7.4-rc1). On SM8350
> boards it supplies UFS and its PHY.
> 
> Signed-off-by: Demeter Barna <me@fromdisposition.org>

Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>

-Sumit

-- 
Sumit Garg <sumit.garg@oss.qualcomm.com>
