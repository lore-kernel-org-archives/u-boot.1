Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0AF5606A684
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 23:02:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=s/ix5R9c;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JCH82Zeq
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6A34A60B74;
	Thu, 10 Dec 2026 23:02:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Gip5wlx25bP3; Thu, 10 Dec 2026 23:02:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7F4FB60B64
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796943750;
	b=MMk1y5mliOeAX311z5jmC+F0VqcHU99Gb3Q6KfZb0gkq9plT3y8ck0NTTfLwGTzVb3vA
	 22jSWWPTsHVYlkyjketG0wwqwsycCSgiYQqvm7WkvidlrsblSY7KN4CzVGVZux//jvMAp
	 siHLpEgvbBAuTcGWMpbccJb7QKn83WOSTd7ExYoXF2EJbUGKRRBgrKG8F4duj2al/7EhR
	 JTi3RycDzJVv8s/O1/OpXEMzFoH3DjaylG46avEs/K9XM6f6/LSpI76YcEdaBbZNGMqyF
	 1lubAbL1HjSE/CMXsMwXpEmXTyBNQwbPVZTTKIhpzpj+Sd2zK34B22f5zl2KbB5ikXw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796943750;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=/0Y0SZpGQ9sI8anzSMcTziuwTBhRRsFnm7YwYVZdQ6Q=;
	b=iRhZ0DwQPr/w/lkZQkZD/rFcyZ6r8LKZ/Ycq47tXYt42NxJ1O9Ardhd940fXvIxOl2lk
	 amL3hIqXT58FEbQ6RjPB6IU4wugVaGsjwxrCD9cKg9jt+fD+HKYcnW/0KAVlEfBEhETII
	 S6HWCLXMhmswGiezqxj+fJwuh+beST6kyVmi4neGeGY0ZqR/G0mIv/e13dr8IbXPFSroe
	 wLyEMnVn5W7nlwDZsyB0jUVLogIkyl1osQX6BxICz2vQl8LxSXzMRlxG7eBl1KQyn57vE
	 uqf6+k/GDMgyLbZB42hu68ZRT8FUG7kSNojZzwxkuOB5OnGLNcgnJjT60eKixnjru8Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796943750;
	bh=/0Y0SZpGQ9sI8anzSMcTziuwTBhRRsFnm7YwYVZdQ6Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=s/ix5R9c0LDyn+jEqlVXdN73LgkpT9O2rv0I/EShDyH+RI+Tknv+g1A8HsNH/SNFp
	 56Ov2TA8m+GF0HXFliRYX1/H3NQd+/A8ZMOqqBVQ4G7D2OH0mYQcDFHiHSmHsyp3wc
	 cPYHRFkezu6ReHpCRW/zao8NT2l/9ZXriZV45yrggBnhuBy3flvMmzv7d9p29UuLJn
	 tH63w0C0KwK8ed3ouz2wiHd/mQtv+9lnKwsI5dbHKDzUtvl6WHugVColPouWMHLZCa
	 IVc3DQqRp28wsEo9ove4AjxFXJUEyCc9UE4aqdg3frb/QEEZsUvduYtlPnhd7ddXm+
	 P6fglp1QbPpGQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7F4FB60B64;
	Thu, 10 Dec 2026 23:02:30 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id E2C14364
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:02:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id D3C2B40658
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:02:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CzNtY8Cf89Md for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 23:02:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org F086440149
Authentication-Results: smtp2.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=dlan@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=JCH82Zeq
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id F086440149
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:02:27 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 35467404CA;
 Thu, 10 Dec 2026 23:02:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B6CB1F00936;
 Thu, 10 Dec 2026 23:02:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796943747;
 bh=/0Y0SZpGQ9sI8anzSMcTziuwTBhRRsFnm7YwYVZdQ6Q=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=JCH82Zeq9o9c5znVBvXi26skeK9tr0inAn/quwt5K7URN9hU0XxNT0mOL4Xhq+fLY
 BktoNiOxgZAnac4id/H/xDlkU3fBieZXAVmjj5HSTVEFJWgsZFbHVOxS3WVpkpRju4
 YYYbPUlZgHfBONt1iC4FtBsuqdNjQeHjIWZ5OwRutLKDTcPHzwLq1Hxw0ddDQRfwWD
 x0CT7yqAu/2lMtC/0rCkfuM/Sc4WEsW6FchBCqmOpvjbDzk3t0k3AUw0kHv3pVhfly
 PpqCOuGRh/ZfR9dQClYiNF6LUfdiM3gdug/5ngnDZei2LDC5PJ/DNQ//31RCWt1Wz5
 ToQ/qUv7i29rA==
From: Yixun Lan <dlan@kernel.org>
To: u-boot@lists.u-boot-project.org, u-boot-spacemit@groups.io,
 Peng Fan <peng.fan@nxp.com>, Jaehoon Chung <jh80.chung@samsung.com>,
 Yixun Lan <dlan@kernel.org>
Cc: Hung-Chun Tseng <alan.tseng.cs@gmail.com>,
 Tanmay Kathpalia <tanmay.kathpalia@altera.com>,
 Eric Chung <eric.chung@riscstar.com>, Tom Rini <trini@konsulko.com>
Subject: Re: [PATCH] mmc: spacemit: k3: Add compatible string
Date: Thu, 10 Dec 2026 23:02:22 +0000
Message-ID: <179694372547.3484256.9662881643672881459.b4-ty@b4>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261121-05-spacemit-k3-sdhci-v1-1-0c9eff3d6b71@kernel.org>
References: <20261121-05-spacemit-k3-sdhci-v1-1-0c9eff3d6b71@kernel.org>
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 21 Nov 2026 00:14:23 +0000, Yixun Lan wrote:
> Add compatible string for SpacemiT K3 SoC to enable support for
> the SDHCI controller which necessary for bring up eMMC and SdCard.

Queued in SpacemiT Custodian tree at 'for-next' branch, thanks!

[1/1] mmc: spacemit: k3: Add compatible string
      commit 9866282fd10b3a21ab8605b2ac6fcb3c3c04577c

Please note: This branch may be rebased to a more recent mainline branch
before the final Pull Request, therefore the commit hash id may change.


https://git.u-boot-project.org/u-boot/custodians/u-boot-spacemit.git

Best regards,
-- 
Yixun Lan <dlan@kernel.org>
