Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB16D606A31F
	for <u-boot@archiver.kernel.org>; Thu, 31 Dec 2026 02:24:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=NA1ft0GM;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QBS217uj
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A6A8A60724;
	Thu, 31 Dec 2026 02:24:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1PE5my2u_LU0; Thu, 31 Dec 2026 02:24:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org BE91960712
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798683871;
	b=e7aLADX4qYbCfssGfmTWQO9EMHuLAn66jZC2m/tDRdTnfwS6+ksC43y0nNl/lCDWkXfv
	 mwbBakx00NgWv9cAljrTIof+SEC64eKH+82O+c6UZaEWb+0pMXrYyoqu2s5j00Z9PelrR
	 21kWOcFcZJTFfelTBwL+IG2Z78sATNSdw9CNT2n4JHphVM/+qGno2gi3ILbTkgunUBwlq
	 HETu3LeDurs0BrNymQKDOLe02Jjd6SLSwFeEzuCaZMdqrz6NfpnFFhui1gFS/3kewQ8LB
	 FKRdk5fzT5Rja0J7eKUbo2BQkvDbfeBHi2s6GYZTFq+qlHLlXt63Drqte/qFIQ9yDKQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798683871;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=1+7A2oTnxIVZipjd7qyMKtimmejqxxVtH2StrmhiyFU=;
	b=svqHP2z3rf+bgMgvbCx5LiiY/der7hbJpKkZ/iS/W5QvD3KucH08ZgbWj1bYhchfyygb
	 WTIjuznfQbF7KHFgxK07jTxyhdUYlyV0CR65xpUHP3zTU25mhmRq57BhN4CWy2uVZtmQJ
	 Hqknn05ICyJEvSiVy3ih3UBjJScqNx9PD+n49I84UmJIxKpkJXbd5vpvYdNshfe6XTp/U
	 LK+bMj5LaqoAr4Oi8ROfhzSUApuuD7a6cr6F2WKB3CrqisHVXRgy99uD0Sp2pVmeVg/0X
	 1CM0gVqLILE11N8BjU89JnOMl3vf5+6TM8cjd7ksXh8vCwrNptmrnr99kFsWvWkrc8w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798683871;
	bh=1+7A2oTnxIVZipjd7qyMKtimmejqxxVtH2StrmhiyFU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=NA1ft0GMHgBNje2DXbV6ZIgG6+/PtcbIVqLeoKP9OeoV+iGeVgVRDSjd7qAiFOc78
	 gpJMJEcmqROzjfcxtCl9Bpj8ECWVlIbth3oInFG0UBAMnzmYtV1zIbb5cDkwf5//2y
	 OmZiAab971XGTSjSkRYA3/l5k/Kv0Zq0UBgYb1KNU2T553jA37vTf72JM6A0QDCtth
	 eCJvy3TVFf+licaSy2anl6PKX7k9607HG7SpEpib+Etb2IcEt/dTKi+BNjra8rvVQq
	 2uC8et/r/2Sjw7mHYFxPT888E/0ksdyjLEPhbsQWr0xNcGCvcGYF2f4DvTAT+2tWYY
	 bQHA8uYgtHAaA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id BE91960712;
	Thu, 31 Dec 2026 02:24:31 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 14A9A1A6
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 02:24:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id EEE38402A9
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 02:24:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SnQRX8p6sL-9 for <u-boot@lists.u-boot-project.org>;
 Thu, 31 Dec 2026 02:24:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 237364029F
Authentication-Results: smtp2.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=dlan@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=QBS217uj
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 237364029F
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 02:24:29 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id DABEE6060E;
 Thu, 31 Dec 2026 02:24:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B01D81F000DA;
 Thu, 31 Dec 2026 02:24:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798683868;
 bh=1+7A2oTnxIVZipjd7qyMKtimmejqxxVtH2StrmhiyFU=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=QBS217ujPusQVUU1Y8VUZ1TfK8h28gWSEc/YVUey6KTnqk4Xwq7QEgmR5ltTyPMBe
 Ln8gdGATs/gghm+ah3rOBRJL+FgodZYZWvb3JD7qfjEkaOeXfuu7fTNwHhDc99QoTZ
 Ltz34PvQL6eIiTJWVmvEvm9ANewEGwKIgbFJTKvWXgAOcpC9ibyXAB0RcoSgCLGkBA
 yDoZh63NEBDl2mnS/8R0ygMMGrTcJaPNmmY3g76Z71RYnOHbkkZ/4lz7oX5LCRhCXD
 G+dsD5ugyPiSwQBeczx0uySgHdbWFvrhLXzpm9TKsxvS3n/WOGhmr88+Mt3xAg9v3i
 zj562G9aSF1AA==
From: Yixun Lan <dlan@kernel.org>
To: Tanmay Kathpalia <tanmay.kathpalia@altera.com>,
 Hung-Chun Tseng <alan.tseng.cs@gmail.com>, u-boot-spacemit@groups.io,
 u-boot@lists.u-boot-project.org, Yixun Lan <dlan@kernel.org>
Cc: E Shattow <e@freeshell.de>, Anand Moon <linux.amoon@gmail.com>,
 Eric Chung <eric.chung@riscstar.com>, Peng Fan <peng.fan@nxp.com>,
 Jaehoon Chung <jh80.chung@samsung.com>, Tom Rini <trini@konsulko.com>,
 Dave Klotz <DaveWK225@protonmail.com>
Subject: Re: (subset) [PATCH v2 0/2] mmc: spacemit: add two improvements
Date: Thu, 31 Dec 2026 10:24:13 +0800
Message-ID: <179868381470.395386.2273497806580802815.b4-ty@b4>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261223-05-spacemit-sdhci-misc-fix-v2-0-613bedf1a101@kernel.org>
References: <20261223-05-spacemit-sdhci-misc-fix-v2-0-613bedf1a101@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 23 Dec 2026 15:53:38 +0800, Yixun Lan wrote:
> These two patches are quite independent, first one add support for
> MMC_HS_52 and MMC_DDR_52, second one enable CMD23 support.

Queued in SpacemiT Custodian tree at 'for-next' branch, thanks!

[2/2] mmc: spacemit: Advertise CMD23 capability
      commit cd818eeb32261e3a3d3c88aa055789f463983e22

Please note: This branch may rebase to a more recent upstream branch
before final Pull Request, therefore the commit hash may change.


https://git.u-boot-project.org/u-boot/custodians/u-boot-spacemit.git

Best regards,
-- 
Yixun Lan <dlan@kernel.org>
