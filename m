Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 984E4606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 08:24:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=RGNc0ANg;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VVJzdWqf
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6761360B02;
	Thu, 17 Dec 2026 08:24:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id na2scjw-p2n8; Thu, 17 Dec 2026 08:24:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B31B760BB2
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797495846;
	b=hR2apr9EeXO+h+xThVZo3Pp4j3jwC0w0uSq5o1ApB8aGaJVNWI4hFZqMbGDyCAS8Z93j
	 hOC+MCa0mzIgqRYj0R6AL6KDRpko+2iZG15MeQg7zxhskMydlHBA5BuRWdiPf0YduPSDc
	 RklWzskqSFIh2xfi87f0kIr5x7Kv/XupOkIQkMgHpn5ZxWMb8Df0IUUmJF/qeqDsSlK3a
	 owNgk2EoR2Sf6mk70ChL92OFsGvd59hXmZelLb/M+/2GBCDYZo/hficue+qHrqmtMkVqa
	 U1WQCwb/hlZ2DLC+JCX4DE+uaStnptW00/n5pMTmkLeKEniM8HCrKNs7lF4LsqWg3fQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797495846;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=rqeKfhTkjczk7Le5tFCsR+oqj5md9qTiaMIWN9mKtYk=;
	b=pSKLfU/c8N5HqEPfGkSo1LGQBiYorq+zTl+/dJHY+RrqTutsliNNKzV75aEoO5kNROln
	 g5uecysz2Zviv0wuOVmDSPRhuVsATg4mq05hOa/j+M7oocu990uNl7s0zyKGVnzO7NfnC
	 vZvqVPz6XcJtucKL1FWkcst7hgjR8j4O6A8EnhUR0ll1fi8kfYplzgPH1IHN59i+BGpAE
	 +akJNmCb6cXM+9i/1k8l40F5pEGEmPNJEh1YXTNmSD5xfdxpEPqAnKRqtHogHpejHEYid
	 jDWlKgc8nLRt9R2zE6YpA5TI/2NmP3mPzfUfEhllpVAo5TofCl848OQe4PuGb5wP3YQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797495846;
	bh=rqeKfhTkjczk7Le5tFCsR+oqj5md9qTiaMIWN9mKtYk=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=RGNc0ANgPcN5qnJY2qdXcjyFTyX3rUtBR39baaaIgmw6wtoMLl27fQKYjny4vYMAh
	 DKEysey67yJ5+O40d6nUmwfdaytUt/k9lijRxQ0e3g4uEYJTcf9ljFpg4D1XDz+wyg
	 vsGIiSxJe5T77beVYHciVdyCkh23yXLkAzh7+sn9RRyXa15xH4K/HZF3rX79Njjx3o
	 o5rPVv38Hd7rPS72Jye5F5Q4l22dV5/6sIxnsIaCakyM6QsYU3JGPdGAFSecBtf4mo
	 i0Q07/7L7Y0RYRQtdtcNQaF+0ZVPF47ioqkvhxSBMUlN0DFlXTh9zatmjRHE5mrJi0
	 VS8ee0CzEs4Wg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B31B760BB2;
	Thu, 17 Dec 2026 08:24:06 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 50A9BE5C
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:24:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 428E140231
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:24:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pXGAMbQmDmne for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 08:24:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 9B4D7400BA
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=sumit.garg@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=VVJzdWqf
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 9B4D7400BA
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:24:03 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 6C8E6400F2;
 Thu, 17 Dec 2026 08:24:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F1531F01564;
 Thu, 17 Dec 2026 08:23:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797495843;
 bh=rqeKfhTkjczk7Le5tFCsR+oqj5md9qTiaMIWN9mKtYk=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=VVJzdWqf9VnPhke4nMkvNKuAJJC1TV0fztWrU3gjymh3bHI8vIu0jbHNkjMJTB3S1
 QrY4tn5lZclXcGh9sRBnvmSjHghZ6qoafNmSIQ7XR4sKGONOz1oqmh4EzZ2uZpRzwd
 1cgE14s51nOR1IfQznM4DJUfdMvUue1wBQ1xIuVMjElWRhtxtAtSqTzYqWj30Z3eK9
 PibykU3QYp3UMmFSnSftMSk53s7MjKyWlxBQVfn4tAadgg9dMqxz6H7GAK3bGizugn
 uc2mEZ2pDC6nn7IUnU1SVAq2AGEypWPuxWUq7OnjnsHDphd3xNPOvOrYTdvjAUlULR
 hZqIOPPzmwlDw==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 6/6] qcom: bind the RPM nodes to the RPM drivers
From: Sumit Garg <sumit.garg@kernel.org>
To: Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>
Cc: Sumit Garg <sumit.garg@kernel.org>, u-boot-qcom@groups.io, 
 u-boot@lists.u-boot-project.org, Casey Connolly <casey.connolly@linaro.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Tom Rini <trini@konsulko.com>, 
 Lukasz Majewski <lukma@nabladev.com>, 
 Jaehoon Chung <jh80.chung@samsung.com>, Peng Fan <peng.fan@nxp.com>, 
 Biswapriyo Nath <nathbappai@gmail.com>, 
 Stephan Gerhold <stephan.gerhold@linaro.org>
In-Reply-To: <20261214-qcom-rpm-glink-v3-6-30ae1820a81f@oss.qualcomm.com>
References: <20261214-qcom-rpm-glink-v3-0-30ae1820a81f@oss.qualcomm.com>
 <20261214-qcom-rpm-glink-v3-6-30ae1820a81f@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 13:53:30 +0530
Message-Id: <179749581017.26825.4805680588885836550.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=859;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=jHn/UJDf+4IlROZ5LPkayCbXnt6SATQw1iwsM+89Q/E=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKV53DaqB0/xzP/9u4d5nNEpaan7+FrbSo94Tw9mmW/7
 l2Xto0LOkpZGMS4GGTFFFlSv36btk3oX22o1QkemDmsTCBDGLg4BWAiSWKMDB8mPn8icUi0ePE0
 naQpOZ+klygdWiJ48tz7hKSWK9/F6hYzMjSKmZ0XdjYKse6YcaJWj49ti+60uMerKrrj2wtXv+v
 wYgAA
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

> Drop the GLINK RPM nodes from the clock stub's list of NOP parents: the
> GLINK RPM transport and the RPM request driver bind those nodes now
> and scan their children, so the RPM clock stub below them probes as
> before. Both drivers default to y with CLK_STUB, so a configuration
> that has the stub keeps a driver on these nodes, an existing .config
> included.
> 
> Enable the RPM power domain driver in qcom_defconfig.
> 
> qcom_dragonboard820c_defconfig is the other clock stub user with a
> GLINK RPM node in its device tree; it gets the two drivers through
> the defaults. MSM8996 has no RPM consumer in U-Boot, so the link is
> never brought up on it.
> 
> Signed-off-by: Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>

Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>

-Sumit

-- 
Sumit Garg <sumit.garg@oss.qualcomm.com>
