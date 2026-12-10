Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA34C606A31D
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 23:12:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=MFiOzEGS;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h/c9w3RT
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6F7E780D2C;
	Thu, 10 Dec 2026 23:12:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NY8vV4tbx1ZJ; Thu, 10 Dec 2026 23:12:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9ACE180D45
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796944353;
	b=sKzhreuYZwGB9v8jbN3++kwTcgYUlgyngaE5UI0olCkavspjMF6kckvyiB5YlzlZDKG0
	 pwnYYdXbMIUI+IGxdbf5ZtaBjfB9kddDc1Wlqf8Vg9/Rja84CGcilphYAxmYlRXVmfMYX
	 UxIMCaPY9AClRhVFddqgeOI6f/wAA6TGuN4QPTD6QLwCocGFvr8vXDJLqjBe7008ow0D7
	 w03VCJfg2+WjEaQUCei8+grnWhNstxK836VOoYlg6X03HJAguNv2CZzXj0EegqY/SUBuO
	 Jf26lK7JLJ2ykyqZ+3qnZ9u4sj1JyRe42ob4hmIxKceS+pIpbSCgzPHFXcate+rHFUQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796944353;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=QiUCM8H0k9w6xNo74etpnlaK5Pp1WUIIkeSx7AX+g0Q=;
	b=n3CNeglA0kTSEC+vzLIMDOu42QsrIlayRUqFDzd4vii26uJhvcyd+35I5+R3WvLGNd+0
	 oKTAsPupiBHBWexVuZlyo9lkQminO3cWDnecws+nWU3WICye/IQq5L9rQ4u92fTbl3unG
	 SgjbHzOD2fNDUrS4HImJdtT5nW9fat6gw87opmndyRgkvJ0DkgKex0djOXWsWJ/6QwxG+
	 t5dTRTdsS4m399+1Y9gmMUQ3tos9zJhHTJdUh0Gg0CgnX6VBjY7xUUuTyIyOvdSXiCwEW
	 9Z5LGngUgKS7m3pqrCw8pYgDSh0zaUB9XqmDPAKdEp3KmaivHIP0uYIzFhN5IQ5I8vw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796944353;
	bh=QiUCM8H0k9w6xNo74etpnlaK5Pp1WUIIkeSx7AX+g0Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=MFiOzEGScRrsrwTOw3mG79Ndz0TKH6YRxzDMuyitZcaXDryQK58Pw1O8IOcWCZEnI
	 jmVOmGJonHXZZTONiVtXnJln9ufbBsgoOqTa53uyHSQSvPpLUMbGHosagmX6cPz6mu
	 gtDvTIM+TlzOGwttAcitMr8Z6Pe6tuEh/GQp2S4vWpPsiR3eJAB3HcY2PmIkaLibbE
	 ROC8Jco9PnYodJ8dRCUwjQN72JchpVI6ndeKnRUqJoPd2zN7ozhuuG5DR2zxcTddoS
	 U7m4mm24IxrT4Ky3ZsoOVFCjW0PsI5UZnq6nlo/cODZutstzSNnuZHJBhPCoPiOpri
	 7Wm90BcP0JmQA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9ACE180D45;
	Thu, 10 Dec 2026 23:12:33 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id ABD1C317
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:12:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 9DE6340C2C
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:12:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NmPVbK60Vude for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 23:12:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7B6B940C29
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=dlan@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=h/c9w3RT
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 7B6B940C29
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:12:30 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D53AF61B4B;
 Thu, 10 Dec 2026 23:12:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D3001F0092B;
 Thu, 10 Dec 2026 23:12:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796944349;
 bh=QiUCM8H0k9w6xNo74etpnlaK5Pp1WUIIkeSx7AX+g0Q=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=h/c9w3RTOqt6vd7dAHyqW4nA8n2TIl7212XXJRcpa56D8vvarFNC3vk4wxFgIMIAv
 NQWkRaDeZnWmeZzbC+g5TNQSwaUgGJtLPDqkoVN9X1CArBanoSNuDpJAuZRztYprSq
 P0aOY+L5wh2hDCynIRC1nrNFig+Jlsz/3Nvq2UI8BHaAebI2kEIsY7+c5u/Wzgxg8T
 g9chgGCAo8Mg2ITebSLzuDNc8hUbznlT3spiibdvght6iFP7eueHYL6W8MYMSHM+a6
 ZAGE7HowRJQK/G9aZ6e5yqzm4GB92Cmt+ZhAaDBk5NMYxtoBXZ+VnyoVWa2gM0Yy5K
 oejTY6r8a8OrQ==
From: Yixun Lan <dlan@kernel.org>
To: Hung-Chun Tseng <alan.tseng.cs@gmail.com>, E Shattow <e@freeshell.de>,
 u-boot-spacemit@groups.io, u-boot@lists.u-boot-project.org,
 Julien Stephan <jstephan@baylibre.com>
Cc: Yixun Lan <dlan@kernel.org>, Eric Chung <eric.chung@riscstar.com>,
 Huan Zhou <pericycle.cc@gmail.com>, Tom Rini <trini@konsulko.com>
Subject: Re: [PATCH v2] doc: spacemit: spacemit-pico-itx: use mainline opensbi
Date: Thu, 10 Dec 2026 23:12:25 +0000
Message-ID: <179694434115.3486594.1717944094273188477.b4-ty@b4>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261209-doc-k3-fix-opensbi-clone-branch-v2-1-ec0cb3b0c75a@baylibre.com>
References: <20261209-doc-k3-fix-opensbi-clone-branch-v2-1-ec0cb3b0c75a@baylibre.com>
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

On Wed, 09 Dec 2026 10:32:07 +0100, Julien Stephan wrote:
> Currently the documentation points to SpacemiT OpenSBI master branch fork,
> which does not contain k3 patches, so following the doc does not build a
> k3 enabled OpenSBI.
> 
> The K3 support was already merged into OpenSBI mainline [1], so use it
> instead of SpamemiT's fork
> 
> [...]

Queued in SpacemiT Custodian tree at 'for-next' branch, thanks!

[1/1] doc: spacemit: spacemit-pico-itx: use mainline opensbi
      commit 21875fe7ff9b68c5f441ce1d4d17e31d39217b82

Please note: This branch may be rebased to a more recent mainline branch
before the final Pull Request, therefore the commit hash id may change.


https://git.u-boot-project.org/u-boot/custodians/u-boot-spacemit.git

Best regards,
-- 
Yixun Lan <dlan@kernel.org>
