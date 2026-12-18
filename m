Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35A07606A33F
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 23:15:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=lI86Q45V;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fEyXSFLh
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 05C5240CD5;
	Fri, 18 Dec 2026 23:15:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id z0ISIkxb0F27; Fri, 18 Dec 2026 23:15:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 627A84116D
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797635726;
	b=TjTQdr7c2bunNT6efasdyaqzeilu6shu3dR06q8tPaVkhCwpbrj18l6RwjcjJaBPdojd
	 CF270RArrqAtQaVczkuhgj9xnplUjX3sYQ9q71AyZbjwjKkfocGwbAQHRyyROzRAqs/VW
	 K1GCjFkFyvA6NORA+5iUQBeciloXQpYZZeqTpTW+91pJ2nrZDnPTHwuucfjfj0G0rxxF3
	 5eYxzMzPYE25lYdSL05w1qkKOi0TJP2pB2z3ItHi1CIV/RTvedNubtQaqLfivZ7JMMZ2d
	 S2Hr8PrjJ2s+vW7+JpLFDw4z3pS1gRLXTv4L02T7Tyj76xw4nUwhhiHmHQfX6jttxPA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797635726;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=c5kwf+E3rMPI48QC/duL3kVhjqVLuqcU6jw9XyhEKts=;
	b=aFFuDbozgi73oUrZImeJh/MxTMwj3MSjIeV8QFsBb/70s3Js9zD2ApWiRRf5J8Bv2rlU
	 FF81XH7I9XGvYohmO2Xn50w6NII9KARWuz+VqeFPTv6sFJnc8hbEjnCWMUx5yuV3H2CQ6
	 kW/M3ZBlFw18oNZyeTcuI51LVH5a3aKV7VPw9TsJO0N/D77T6jFBGip1KCCG56TKM8pVX
	 B81f/gndsQ5lnudFFZjYSsBSkvv+Rv8MhFf/v6vbsl61IVsqbCcrCbARhplf14ctYRIHi
	 2SB822PEYCrzrB68JbvnDc15OAH7FParbe9aTZiUTqAq0l+c0WQN1Wb/2LWsZV0Thxg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797635726;
	bh=c5kwf+E3rMPI48QC/duL3kVhjqVLuqcU6jw9XyhEKts=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=lI86Q45VQ1tQpSxVA7S4xl8m9DwUu1Yt83i4ufkbJtLn3tTXgVbkC7zKmVFCdAvbJ
	 j5oLfn5BNXs8C0o4mpBDq0ISfxHimtsln/GPX72AJIoscvwXr2UR2Fxie/ASEo5Q4t
	 rU9//gZofQ9/pDrwLuPo+BpNxd/0hN1VwthiEJ/cT/e3mw8rRFU9Nr/VBKDG/4++A7
	 1oR3+PLt7C9MCsMF0KZWQ0jN9xVfk+QRHAFozDc6kgvh2ApIM9nDEk8/lSJ/PwedXj
	 mkPhf9eJhFyQ6n8MZvmk6gsnhj1Qv5s9vx8KvS12LE1RMVuiHDfMXpREFd+Q4WT0ZQ
	 2Zmv54nMbAZFQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 627A84116D;
	Fri, 18 Dec 2026 23:15:26 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id D30B7311
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 23:15:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id C568D61003
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 23:15:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nLhyHaU6AtSW for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 23:15:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2BE096100E
Authentication-Results: smtp3.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=dlan@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=fEyXSFLh
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 2BE096100E
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 23:15:24 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7C29F45126;
 Fri, 18 Dec 2026 23:15:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DCE6C1F000DB;
 Fri, 18 Dec 2026 23:15:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797635723;
 bh=c5kwf+E3rMPI48QC/duL3kVhjqVLuqcU6jw9XyhEKts=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=fEyXSFLh/Y23yvyrrjeUzGckgEgUu8HyawnGoPkosi7xpdAW5xGjOKWErzePiW+mZ
 XlLx9wcdnSVWnPeYMGwW4HxjpoqGaka9HiTUunKALBOL5JdmjX7gCeMvAT4UlFp/sG
 xd7PL0z+BsJfiCDBd3Enhs6uACG8QdfYYBwGM9CYRMOMYNBjb8TTeyapY+0YQqaUJw
 LaNpYgVqnsbytoIBmPN+QOV6soOsU2oTmRoOupeDr/yN/Z49BQFi0TpwprHa34oyW1
 MmwugsfzlNB238l5nJoVMVuxsWVcNWX6bkKDSEJTEAqidVXE19+5armGBe23ShCeI/
 srJskyFnsuiKQ==
Date: Fri, 18 Dec 2026 23:15:20 +0000
From: Yixun Lan <dlan@kernel.org>
To: "Kathpalia, Tanmay" <tanmay.kathpalia@altera.com>
Cc: Hung-Chun Tseng <alan.tseng.cs@gmail.com>, u-boot-spacemit@groups.io,
 u-boot@lists.u-boot-project.org, E Shattow <e@freeshell.de>,
 Anand Moon <linux.amoon@gmail.com>,
 Eric Chung <eric.chung@riscstar.com>, Peng Fan <peng.fan@nxp.com>,
 Jaehoon Chung <jh80.chung@samsung.com>, Tom Rini <trini@konsulko.com>,
 Dave Klotz <DaveWK225@protonmail.com>
Subject: Re: [PATCH 2/2] mmc: spacemit: Advertise CMD23 capability
Message-ID: <20261218231520-GKA343682@kernel.org>
References: <20261213-05-spacemit-sdhci-misc-fix-v1-0-2b5a5cf58389@kernel.org>
 <20261213-05-spacemit-sdhci-misc-fix-v1-2-2b5a5cf58389@kernel.org>
 <c68f1cce-885d-4443-abcc-5675d845db43@altera.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <c68f1cce-885d-4443-abcc-5675d845db43@altera.com>
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Kathpalia,

On 03:13 Sat 19 Dec     , Kathpalia, Tanmay wrote:
> 
> On 13-12-2026 12:21, Yixun Lan wrote:
> > Advertise MMC CMD23(SET_BLOCK_COUNT) capability, so a multi-block
> > transfer can be performed using this command instead of a separate
> > CMD12. CMD23 will tell the card how many blocks to transfer before
> > the data phase starts, so the cardstops automatically once the
> > transfer complete. Compare with using CMD12, The downside it does
> > not always guarantee the completion of data transfer, as the
> > underlying device might be interrupted while data is being processed.
> 
> This sentence is inaccurate. CMD12 doesn't affect whether a transfer 
> completes.
> It ends an open-ended multi-block transfer. CMD23 lets the card stop 
> itself after
> the set block count.
> 
Ok, thanks for review, so how about I put it like this:

..
CMD23 will tell the card how many blocks to transfer before
the data phase starts, so the card stops automatically after
the set block count. While CMD12 is used to terminate an ongoing
data transfer at open-ended multi-block read or write operation.

> 
> >
> > MMC core will clear this capability for device which don't support
> > this command, and fallback to use the CMD12 path.
> >
> > Signed-off-by: Yixun Lan <dlan@kernel.org>
> 
> With the commit message fixed:
> 
> Reviewed-by: Tanmay Kathpalia <tanmay.kathpalia@altera.com>
> 

-- 
Yixun Lan (dlan)
