Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A188606A322
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 07:11:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=GtUQwKue;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ux8ysCX4
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id BD966850BF;
	Fri,  4 Dec 2026 07:11:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eO5Xo1wfHX2Q; Fri,  4 Dec 2026 07:11:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org ED46284FCC
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796368311;
	b=RPw9Lx9+ej4lvlfB5Olbo2m8+xWKG5kZda3if46dG0KBkDkY5aIAKXXAfia5OAkl/uyv
	 3x0CM1Q6M9kVbjYpOd7jIVMecDvK1fBZ47C2QzeOktwO8HiA6Xuf2FMtI6HUDZ2ViSRLK
	 0Uz8BotnusOSvWQ7Hl0LtF2x8xqi82enjb9VrywfJZ6AdtdGIaKehuCKvvAzEOFbuuwc6
	 TLWnvorR1guRM9DQ6jcrAXdM+tG4W0pCSuT60a1msFUsKqlas2WmIhK04Mqa+W9FJ0EmI
	 W9tvl0vzSMjGfis0siywOoevejh5t4N4IgoTBHTOGmmNScuPWF0wS9fd47iNTXxu9/A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796368311;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=BGyR4pxdujcgBvbOqJtNevEdI0IlZjuR942WgbioGPs=;
	b=ZYBqRQmM4RqtlwSvxnFCt3TfODkkvf/IarrAMhAF5TCwn5yYvZyJiG2UneCeMxIzH5fX
	 CZizPn5Lm6uqOkpbSv+hV4G0pzgWm2TJhbxzf6WztnuvlE7WIRqehurXhLxAOS3sNqS9e
	 R51nu8w7ac7UVx2B7CqnX7DmSXCLRQxxMh1uLgUbPs+x5G1OhMvroD3kOPtZZU+EW0+9T
	 LBp5y+X7qp5lI1NIS5ucfGijGkjgkeDiu4+XxD7cxc5AkDfXIN5v0JIEaIPfxm9MOoy8a
	 Nn81P6aaelWfy2PsIifLSFYp37apMrLd3oea5oW2LAvPbw8ztfcUZSYPaJqCxTpoYfg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796368311;
	bh=BGyR4pxdujcgBvbOqJtNevEdI0IlZjuR942WgbioGPs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=GtUQwKueVxfaBcH8vTiqZpGk9JHIulcibnHwXH5KAigSyh+EJw7c3WNZBo7vjvmEC
	 B3YGHrzJMbf1qvpVPdn/hRTEtKQN66Zs1se7n6/i53ZbLqjuAgln3jbyGmS2Y6la0u
	 G733APDC7EFhqI2BLcnmxFeVdlHgs47AYQjJe8rybPGHXPERKek4XRF2VVTnIninSP
	 BsCJeqJXUl0HaDNYp/djNJgzJfMaHWoUtRPr17gcPWk0lIfZqLaay3ddBKer2pdweR
	 JHvL7GuNE7eRyij5vn4/Ou9Z/A/sE9wEQ1IAJP/KQTOLR/sIkf1VhFqxpYhlu/VZcH
	 vkfqxMppCztaQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id ED46284FCC;
	Fri,  4 Dec 2026 07:11:50 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 68867E0
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 07:11:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 65EA660E86
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 07:11:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Q3GdlZeYmdBj for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 07:11:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 850D960E04
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=dlan@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=Ux8ysCX4
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 850D960E04
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 07:11:47 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 215BC601EF;
 Fri,  4 Dec 2026 07:11:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F1DF1F000CE;
 Fri,  4 Dec 2026 07:11:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796368305;
 bh=BGyR4pxdujcgBvbOqJtNevEdI0IlZjuR942WgbioGPs=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=Ux8ysCX4Iagwyt0RN4cL4/7sJqvGGA30q6T3NsQ5F6EAhF8EnpQyexElp0ap25CBi
 tyK61/6XeCiKmoj7c+cnrNsXzPzXUCNkjeIy/HC4EDmb8ehartetl9bBELLIPxQRo5
 A0KBDTPVRJfG71UxM88j5rFhQFjbR9z3wpQGsz0//ybJntM0pvIrSUYiCeb/UZuymZ
 A5FfjAN08G/d19X7+3qk5sz92z6TONG20fcARA/l8vmXwOEhmVmblO/C6vMezumYID
 Wmm3v0cIfuWm5CNSPGdiG6Syko/6RRGtzLYNDPJla/U3KiyEW0pjXVYK3IkSq8G4d9
 tYCmYIrtjICEQ==
From: Yixun Lan <dlan@kernel.org>
To: Eric Chung <eric.chung@riscstar.com>,
 Hung-Chun Tseng <alan.tseng.cs@gmail.com>, Tom Rini <trini@konsulko.com>,
 E Shattow <e@freeshell.de>
Cc: Yixun Lan <dlan@kernel.org>, u-boot-spacemit@groups.io,
 u-boot@lists.u-boot-project.org
Subject: Re: [PATCH] board: spacemit: k1: rename configs/k1.h to
 configs/spacemit-k1.h
Date: Fri,  4 Dec 2026 07:11:36 +0000
Message-ID: <179636677061.76635.7944542156200452508.b4-ty@b4>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261130093922.98034-1-e@freeshell.de>
References: <20261130093922.98034-1-e@freeshell.de>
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
X-Spam-Status: No, score=-14.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 30 Nov 2026 01:39:12 -0800, E Shattow wrote:
> There are multiple vendors with a "k1" product so let's prefix this
> global include filename with the vendor name.

Queued in SpacemiT Custodian tree at 'for-next' branch, thanks!

[1/1] board: spacemit: k1: rename configs/k1.h to configs/spacemit-k1.h
      commit f609c877b08af501932dadf2f05bac9be0052052

Please note: This branch may be rebased to a more recent mainline branch
before the final Pull Request, therefore the commit hash id may change.


https://git.u-boot-project.org/u-boot/custodians/u-boot-spacemit.git

Best regards,
-- 
Yixun Lan <dlan@kernel.org>
