Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28AE2606A31A
	for <u-boot@archiver.kernel.org>; Sun, 27 Dec 2026 12:42:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=nZUw5AdG;
	dkim=pass (1024-bit key) header.d=ziyao.cc header.i=@ziyao.cc header.a=rsa-sha256 header.s=zmail header.b=PmGn3t0+
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 70320605EB;
	Sun, 27 Dec 2026 12:42:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Tk84IjPYD4xU; Sun, 27 Dec 2026 12:42:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org D0AA5605E3
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798375324;
	b=PwpG62O21P626+E8Qfj/SB42b5pqIazp2h6Cnf0kx7VBGDzYl7mxxwgypzcPMQcZ/blt
	 6lV/XKrsUqTGP185hlvWqYyedI99vXX4z7a+XJWFP1w1SkbRIsg2NUbfuV2rsnD1vk01L
	 Lve+hIVLZhKLROSo+cXCup2wuasPho+TOE2k5GlwGUoIYq2IH+/7SDMBsbc9583/mG9AZ
	 fQc0wD/Pg5z1oh6yNCc05ac8lvp77brIeQpXtZ9kSUwpcqnmeVnimk074Xp46DFsMSvAs
	 RSGz4gw2C0US7ExP3JZOWjQH0+QUp9iCU9D0P255FYw05AzdRZ1wSOgXjsd1qcoUMvA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798375324;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Zoho-Virus-Status:X-Zoho-AV-Stamp:X-ZohoMailClient:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=LRzi9juEvh1iyk+SoYG5DNenTk+nEhcysCzYJOICye0=;
	b=qbtuFwMSS8Y8xE/N5lBwqs28nOccNlVsp77zQAonlNUs7FJWF6p35Xtp1AngtxTCjiVS
	 p1BPqAR/8ny48PO/NFpmalbPYgJ+s+N8X9LYX3g/+J7ghYQw3w+8Fv66LOCdUmQ/PCK8u
	 PsjqwQuRfyqYYV11scc9NlYo3g1dwGXZijEzub8zutXZ4lb4evy7ZandXixUeB90HW+vs
	 pgPf7emqahPlSBc3AAJdg41wMD0SxMxOjzmbaSjCfWHyPUybWzb+OuG0/qYHQ83Lkv+vu
	 F6lUeVGWzPifOvktrro51g3LnG79Hci4nlNubTEnyrl1Pnk64VypdPo1SEMXhlBlJpA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=ziyao.cc;
	dkim=pass header.d=ziyao.cc header.i=@ziyao.cc header.a=rsa-sha256 header.s=zmail header.b=PmGn3t0+;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798375323;
	bh=LRzi9juEvh1iyk+SoYG5DNenTk+nEhcysCzYJOICye0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=nZUw5AdGRBFk9HRfUfC/4qrVQJQfJbc8GA3iZC/Le3UyGH9gAZGWG3ISkE0nhjv/9
	 ayIjEhq0P2DCUSXXgVxtmdESqpx6u6RzsgCkLpvHhQfZQ1g247B2GZfW8wRiae8KWd
	 TMyL49IuFKdly2eeSTwC4CJJqPhXMDWgTXlNMHHW6NPbFo7sUmEHbmDaAuUyXRzsfd
	 0QLVvleWKuTlYwEIEpouMTuoXakT07egfwOTkszInCv0SFwBJ+fIOF87HKP7hwRX9d
	 7AlnD1qwuqq6LCGOHRVlqRk7Uw0vnTlqtoJTwOBYPKPh7nnlXvNJ6zdmC0MFM2PVVd
	 iFssULVBsPx/A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D0AA5605E3;
	Sun, 27 Dec 2026 12:42:03 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 57561D3
 for <u-boot@lists.u-boot-project.org>; Sun, 27 Dec 2026 12:42:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 4920A605E3
 for <u-boot@lists.u-boot-project.org>; Sun, 27 Dec 2026 12:42:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hZZ2klLpRock for <u-boot@lists.u-boot-project.org>;
 Sun, 27 Dec 2026 12:42:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 857E5605CE
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=165.173.182.15
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=165.173.182.15;
 helo=sender5-op-o15.zoho.com; envelope-from=me@ziyao.cc; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=ziyao.cc
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=ziyao.cc header.i=@ziyao.cc header.a=rsa-sha256
 header.s=zmail header.b=PmGn3t0+
Received: from sender5-op-o15.zoho.com (sender5-op-o15.zoho.com
 [165.173.182.15])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 857E5605CE
 for <u-boot@lists.u-boot-project.org>; Sun, 27 Dec 2026 12:42:01 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=PmGn3t0+6s4TzBiWZ0xYe2C7Mdlkhm8+4Fjq3lfn6QAUqe5Ti5Ek9qRkrF3R7rIQEm4PqebaUM2wyUkKk62vPaTszsnSVEI2yF7a/GH+Ki2k+krGPQONTX42jPJWjZI0zq8p6RgkB4SJ+FBLmfa0JPuVVqGrElAS3uEezMeTvBM=;
 c=relaxed/relaxed; s=zmail; d=ziyao.cc; v=1;
 bh=LRzi9juEvh1iyk+SoYG5DNenTk+nEhcysCzYJOICye0=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798375288730945.0081205255153;
 Sun, 27 Dec 2026 04:41:28 -0800 (PST)
Date: Sun, 27 Dec 2026 12:41:21 +0000
From: Yao Zi <me@ziyao.cc>
To: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>,
 Yao Zi <me@ziyao.cc>, u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Tim Ouyang <tim609@andestech.com>,
 Leo Liang <leo.liang@sifive.com>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 Marek Vasut <marex@nabladev.com>, Michal Simek <michal.simek@amd.com>,
 Hiago De Franco <hfranco@baylibre.com>, Yixun Lan <dlan@kernel.org>,
 Raymond Mao <raymond.mao@riscstar.com>, E Shattow <e@freeshell.de>,
 Zhuxu Ran <zhuxu_ran@zohomail.com>, Guodong Xu <guodong@riscstar.com>,
 Stefan Roese <stefan.roese@mailbox.org>,
 Chris Packham <judge.packham@gmail.com>, Adam Ford <aford173@gmail.com>
Subject: Re: [PATCH 1/4] riscv: cpu: Add Tenstorrent Atlantis SoC
Message-ID: <azEHcb0pFUUID6hS@pie>
References: <20261201-atlantis-v1-0-0533117f3090@oss.tenstorrent.com>
 <20261201-atlantis-v1-1-0533117f3090@oss.tenstorrent.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201-atlantis-v1-1-0533117f3090@oss.tenstorrent.com>
X-Zoho-Virus-Status: 1
X-Zoho-AV-Stamp: zmail-av-0.2.28.1.5.5/298.372.61
X-ZohoMailClient: External
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 09:43:53PM -0600, Anirudh Srinivasan wrote:
> Introduce Tenstorrent Atlantis SoC, a riscv soc that will be used by
> the Tenstorrent Atlantis EVB board
> 
> Signed-off-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
> ---
>  MAINTAINERS                      |  6 ++++++
>  arch/riscv/Kconfig               |  1 +
>  arch/riscv/cpu/atlantis/Kconfig  | 14 ++++++++++++++
>  arch/riscv/cpu/atlantis/Makefile |  5 +++++
>  arch/riscv/cpu/atlantis/dram.c   | 21 +++++++++++++++++++++

Could you please use the generic CPU variant instead?

-- 
Thanks,
Yao Zi

Meow-mrrp-mrow, I'm a cat.
