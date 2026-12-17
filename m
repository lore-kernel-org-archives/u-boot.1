Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4B4D606A680
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 08:50:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Z9p2zMkd;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fd4Z+Glp
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9EA5B60B6C;
	Thu, 17 Dec 2026 08:50:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ybW4bow8CZ4g; Thu, 17 Dec 2026 08:50:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0A85760B9D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797497401;
	b=iO1bLENkci9czSwL387rSvRE887mt6JPwEFGfxqvpBkr09dTbu/VL+b2jo1UgULVaG6E
	 4gSODE8V5G1/4pu1krAAf0ek8erQnhagD5/byxGE/5GOVv/pvBR6y5cGz5RFhb0EZy0ue
	 syQAK5mo6Le/0CWrmlbxxK8y1gfZjLyKFh9+dMHtz7G0MVN7DqaUscw+74nMPN1Hl6DGF
	 b9/P3MECSortOh59klst0LaPcxYiN4v2WSn4AmsXK4TXcWtip+P9PXx/MxF46Glphj+vN
	 63tkthyktadwmP+utfo1AWz3Zd9hmNgbuOsl+jxoRgWj0VYkZ34Mg/vBDdVvC95q6yw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797497401;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=KaaBUesYRhOdnxUz3j4T+GV63A/xjz+qpLZu7aud5cU=;
	b=YVQovu6j1zr9+J0rLLVApZhtiLB1qRkbD7KkcEs6Fmd8+irToyTe3Tw3vCFjt5MWfU4a
	 BFqk67Qnpt2puGDB9SSaA+uQ4SVsWSPWSN6o29NL6vtGRWjqiLSN+MKv2O15mDlmxJe5p
	 kYaQUmWP64NrpU4ISuPYXqU+ktJVYoWfB2LG5IjlMxJcRmkNmiN7JSPn78FekZYdpl4Tz
	 8DWG+CjzFNlLVYvZGWW1YF2hSkzaK326NogMICPOHVya7NrHBCSY/nibZtSEIm+dkB8pD
	 X0SXDldsRVInO2qdZbsNmFHZy+vx828pAI0xzRPTcC4pzL98GHk2LOftU8JPt0dCXVA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fd4Z+Glp;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797497401;
	bh=KaaBUesYRhOdnxUz3j4T+GV63A/xjz+qpLZu7aud5cU=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Z9p2zMkd9oYyNE7KvcDID+70dcoG52pnWYC3lj6MdoY+qPQ1J+lN0dhlNijMOP2Vo
	 FjbTDAaBVAfWB05Fx/IqDVGyqsQDUTF6GHA1KBQkKGSgqa5rMDZT+QJChpVYQyDBnn
	 OQJHzqnPOTfIxvCs3hpCXZ9O+0A/UxT1ftfVOm+NdBRrxZ/1ayWJTQDOuG59YlE2C2
	 7ALGTG6Wh8E6w0g+o4k938HsUxiPsN4TsMbyk2yRXlj/1Ixmo3x+1KxcMBkkCSDPiO
	 xyL6BshWg4+0WKQB74UMGsK5UotsN5bCZj5GLf8c62DBRVs7J3UM7baB+6LNi/Wg+4
	 gEn910StUUoLA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0A85760B9D;
	Thu, 17 Dec 2026 08:50:01 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 0E516E5C
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:49:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 009C960B9D
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:49:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Xjnp2SsdOG_c for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 08:49:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4ACEC60B6C
Authentication-Results: smtp3.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=sumit.garg@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=fd4Z+Glp
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 4ACEC60B6C
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:49:57 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 061B460E7D;
 Thu, 17 Dec 2026 08:49:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 562F21F00936;
 Thu, 17 Dec 2026 08:49:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797497396;
 bh=KaaBUesYRhOdnxUz3j4T+GV63A/xjz+qpLZu7aud5cU=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=fd4Z+GlpZK7oo1dwioIhTH+ieTG3vjutrsRRWXAjCw3tI+4Ix2m+Mn4S5axLcN5nw
 tP4FmscNgx7Kn9H52lk+FLT6fHQpWH6TSTkS25WpVL2t6YildOxhEm/U2IKBqE5bCE
 SKf2zjNmFpdcg4kUfD6HZkturbo3tTbf0aGiyKJt9BO1ibOzqZRpJgFjr1kArmmUHh
 bA6T2pCArkP4CmM2aaJvZzb199X4fzlXjzR3fELlG9c4YdTNd4KstoOnLCzuJrvHqJ
 irX8St6W/NIbxvrkQsgA7KPC/LCSAqU8dFlkExnRuRPE5jBUwxKj07fdNwBBb5Z8qJ
 HBfoLEh8EX8kA==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 8/9] phy: qcom: Add SM8350 to QMP UFS PHY driver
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
In-Reply-To: <20261114-sm8350-support-v1-8-414271f59474@fromdisposition.org>
References: <20261114-sm8350-support-v1-0-414271f59474@fromdisposition.org>
 <20261114-sm8350-support-v1-8-414271f59474@fromdisposition.org>
Date: Thu, 17 Dec 2026 14:19:00 +0530
Message-Id: <179749734086.26825.10919437810852941466.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=318;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=/qMQkjpDLHInuAEn7VT5yl9/ngbqZnUtE7F3uuDFTLs=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKVFzFX3fEPvti81Prw/DiDxfax9mn9FTOe8lW+rFx2w
 OFIy6GrHaUsDGJcDLJiiiypX79N2yb0rzbU6gQPzBxWJpAhDFycAjARz02MDPde5h8Jv5Suct1B
 Qa2kuumYclaCu/OkTebvj0c81FnkasPwh0s9y+3p9ciMX+8+7O93DjidYh148vq7gCDFBEnXnCW
 1XAA=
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

> The SA8775P configuration is made of the SM8350 init tables and is
> Linux's sm8350_ufsphy_cfg, so reuse it for SM8350, as QCS8300 does.
> 
> Signed-off-by: Demeter Barna <me@fromdisposition.org>

Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>

-Sumit

-- 
Sumit Garg <sumit.garg@oss.qualcomm.com>
