Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 901E7606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 08:29:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=vXbFBhRz;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dm3aDKp/
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6841E40CAA;
	Thu, 17 Dec 2026 08:29:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id URHp_x_rZlU9; Thu, 17 Dec 2026 08:29:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org AD89A40CD0
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797496151;
	b=OHyg5K4HPMQfZRmQTVsWGkNi0PUlhi2GsRTWo3NL1KA8YRL/hFoKH+CbDd56sVpP7vWk
	 4RXU6eLLJFH/ztFiMWGq+qrLA2PuBCnJ2jblqdD0prr1mVkgrOT9/qGdVLAMDCcbuH/S6
	 2pToKhpxh1bekZzZ/dzZONizgPpKPbYVXTdy+40V8cYPiNf/y7AJzDhzQI5901wsH7Gz2
	 nMJmE2lidYxsmRu0B02sjxPFtEBbuEEtp9MfHp940TkcBP7slAJUvVfonKF3jzPrkDBVc
	 PdmAoPrl/pz4eXU5V8xcOym0K3bIDh1txZrcXjLOx8bebAZ5oSlltLyTI7tSMcRRZjA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797496151;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=9+DOSJv4KX3nP8IzPNCxwC6T/XQhTcLfgxXqQklSnIM=;
	b=ISK7feCawr2I702eC/I5ylaqCfW/gb1ZRwId2X7RIx+S33IVnfrXgyuvbWGivf/bDXKs
	 sPaRhfZIH/bZMrdHuUUTT4Ip7x7MlWvGzgxS8h7yG5myCMrv0K0uelfWf7nRZTOsN1S1b
	 dHiG4rLkCuX5ItSNp+XYqeHG+BCpqmJDemU2MRtvYi86cYNWkAkQRhEMR33r/PF75PS0B
	 CclFHxhTTbxCCGRXt6xCMsAiobIO78KC5X1GR76amOtaP+VnLHjzvrqnq5+z3+uSRM57M
	 BnMyusa6ZZqG2lwwhaBnFPy725t/0+EKD4KDq68epvJtz8tGbZiXNrShx0KGV2mQ2nQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797496151;
	bh=9+DOSJv4KX3nP8IzPNCxwC6T/XQhTcLfgxXqQklSnIM=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=vXbFBhRzRcxoZ+5T1w2wXVoD8STDIsXhX+1h+swl+RCsPaIT8T1o0SbGpCaaHhclW
	 dDd0jvUITV3fsW7axjqcSWVGVJpIc1SQUvxcOzWqmU0lQYiN5YFPTyQnqxW88l0lBc
	 krWYCZLg76t5a1pFaqZOVcx/PUAhWxvWJhLEC5vCJ9LH8FRbMcHcsSrmXq35CEx+ZD
	 Tlm5aPNuXGgd/hDtHz3DymqHpza9Upk+m05QYuvahIajM2YbFlOzRssRvDpn7o9IdT
	 kDQTiqcGnK+S/sdSzHXLtEOHXOmUXaVvdBcl/FzUFtP4OKEuuPK9R9zOHY6QsMFYeH
	 4n9JlgDMTNTMw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id AD89A40CD0;
	Thu, 17 Dec 2026 08:29:11 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id BB9B9111
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:29:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id ACFF540231
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:29:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 82wqMl9X7T78 for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 08:29:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 16276400BA
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=sumit.garg@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=dm3aDKp/
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 16276400BA
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:29:09 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id AFE3B620B6;
 Thu, 17 Dec 2026 08:29:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 89DA81F00936;
 Thu, 17 Dec 2026 08:29:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797496148;
 bh=9+DOSJv4KX3nP8IzPNCxwC6T/XQhTcLfgxXqQklSnIM=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=dm3aDKp/UwijrxWtfl2NJjU08pCUvNfuaB7VI6d92SodD5mEX8ByFOK95ve1pSIH+
 CwkE8AyNmtZPwzzrAFefq01pcu/4xd/3B/fFMq+WEviF5JtF9uUlIhVUBgRZm9ITEu
 2l43V/EpviTavvgRQupSy4PLxH8aH2mhl69a5Zn1fbgDXrVXwzW+wMi7Fml/mq/Jrh
 EhSvGqUV1lxuBQRDvWZgM54ug7U3B2EEC4TK8tbjQFZMTR9+ueVe/YDOOjJh4JIsnP
 uTrr+Tm6pDCVZ1v34UFO+SLn26r9aTAMPceXiS2buTeNYG5b9SXOxPPem+54kn/Bla
 MFIekIFpWE+QA==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v12 3/7] arm: snapdragon: Add CONFIG_QCOM_SNAGBOOT_MODE
 option
From: Sumit Garg <sumit.garg@kernel.org>
To: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Cc: u-boot@lists.u-boot-project.org, Sumit Garg <sumit.garg@kernel.org>, 
 u-boot-qcom@groups.io, 
 Rayagonda Kokatanur <rayagonda.kokatanur@broadcom.com>, 
 Tom Rini <trini@konsulko.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Casey Connolly <casey.connolly@linaro.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Johan Jonker <jbx6244@gmail.com>, 
 Tien Fong Chee <tien.fong.chee@altera.com>, 
 Michael Srba <Michael.Srba@seznam.cz>, 
 Sumit Garg <sumit.garg@oss.qualcomm.com>, 
 Aswin Murugan <aswin.murugan@oss.qualcomm.com>, 
 Simon Glass <sjg@chromium.org>, 
 Hongyang Zhao <hongyang.zhao@thundersoft.com>, 
 Linus Walleij <linusw@kernel.org>
In-Reply-To: <20261202-snagboot-v12-3-ecff58506766@oss.qualcomm.com>
References: <20261202-snagboot-v12-0-ecff58506766@oss.qualcomm.com>
 <20261202-snagboot-v12-3-ecff58506766@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 13:58:44 +0530
Message-Id: <179749612461.26825.10443351143333199962.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=551;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=w5uOxsq8h81ejWZUsRa4WS6lW/+GzEOY1CYF3g3lDZM=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKV5zoofDhssd0qP7nwlN+m20HfnPh2vF98LsV8jvhuk
 YU//m3r6ChlYRDjYpAVU2RJ/fpt2jahf7WhVid4YOawMoEMYeDiFICJSAgw/E/89ublZoYjVpYC
 uSt/px7QlftykUlc8qf+xC8n77HuUTzCyHCr6EzfocCaZZurp/KZi+2Y/9XhysLbSbaMMvVJj2p
 5nnICAA==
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
	SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Add CONFIG_QCOM_SNAGBOOT_MODE to enable snagboot mode on Qualcomm
> platforms. This config automatically selects the required dependencies
> for Snagboot mode.
> 
> Add QCOM_BOOT0_SNAGBOOT_MODE as a hidden boot0.h config, selected
> automatically by QCOM_SNAGBOOT_MODE. This boot0.h config is for
> disabling MMU at the start of U-Boot execution.
> 
> Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>

Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>

-Sumit

-- 
Sumit Garg <sumit.garg@oss.qualcomm.com>
