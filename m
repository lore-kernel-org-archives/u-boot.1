Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52B00606A31A
	for <u-boot@archiver.kernel.org>; Tue, 22 Dec 2026 18:20:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=vkdb0g9a;
	dkim=pass (1024-bit key) header.d=ziyao.cc header.i=@ziyao.cc header.a=rsa-sha256 header.s=zmail header.b=bkv43n9v
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 251B060A69;
	Tue, 22 Dec 2026 18:20:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FAh0adUCyhnM; Tue, 22 Dec 2026 18:20:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1EA2D60A44
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797963637;
	b=FPwWzGhyLr+LzOE1aRj/P558S6A9W35MuDVbYKUfxDFwvwPLyX97Jd7I9LPnQeEMHrru
	 90Ewg5cuNFBX+aCzitvvxzZ5NXYpRlU1ccnxJ1n27rDzpB955uLtk+M3/R8RTTRDRiasT
	 8iDiTjXlEQ7UTO19Solx49D+SBohXYZe5BhsVPtWjF+zi/8Z2uszZ19qBziG3O0HrNL8U
	 Quitja5AYB5BqzqSPM25RnXIEB6H1DUQ21U8vumLjdjNYbJ9AickEJC/0L3fWpmzBMKo3
	 7R5rpc80jWvOMp1yRpZ3GuN3gu1HTf7aqlR/wdUHW2rhv61y03d79wdKHi4NWC6PNBw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797963637;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-Zoho-Virus-Status:
	 X-Zoho-AV-Stamp:X-ZohoMailClient:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=nT4x04ExudUAAwaFzPLlYhFy/DeRXy8drxslrh0di+8=;
	b=DTTNbypQfUY/SoH6AYp9b306aPW7DrD1NOc6GyEC/M2EKKi6AuCu7Znq8Mx2p7/aAfuW
	 NTYwg4Ync5gIQQtS89A8Yw43i8BtOTO+C1J/BHsTRRye9p0yT/nj8v5L0RmO121wMVYm5
	 8GdmrvD/Ymg61lSGm0W0k23f/Z9v+chu5VFhaOwZb8dMlD4zmn+Gbohrd8Ewgm/UwT+BP
	 sqWcJ5/NWcTPC9eh/TF5LKLUrntb6l0lJ4w3R8tVGyWTIqx4/HyAVHQKZZ6LyNrJ4ofIv
	 +0bqLCV+1TPE4SjwtXFZKzkmsAOhbpUPGTtqtoyQ6f/JsW4q3cURTobsW3arBXF74nw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797963637;
	bh=nT4x04ExudUAAwaFzPLlYhFy/DeRXy8drxslrh0di+8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=vkdb0g9aEmQ04kjJ0xL0BnxGPVk0Tu0344Q+hWhbo9gpfu7nc44IKEqhzPUnGIpbR
	 kYlpNdUSsb+46lro2BhMxnDqGnHpwJY5ohBgBCOpM29u1+bWc6qt1Owojw3tNHut2C
	 cwcQYbNiKXC25qKBKiB+FkvCJ8SEJNAwvv7mLSVzxao8hEIGrLbS/gE1DVFOtldxe+
	 RUIJ7QCKedINbXMF3Ri17E9PZrjF/d79zQQ4woyQcUTN9foY8hTaeFCthAEkOzWPhR
	 q3jQI2kW8Plce5/kPCaB2gVTRGlCvxuZlAwUK7WAQits6vktxW8JBapDv3urXk74NS
	 m+G6Hu1a9uK6Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1EA2D60A44;
	Tue, 22 Dec 2026 18:20:37 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 2C2EC3F2
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 18:20:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 28DE7400C8
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 18:20:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id do5luON1s9mx for <u-boot@lists.u-boot-project.org>;
 Tue, 22 Dec 2026 18:20:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 3223A40098
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=165.173.180.15
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=165.173.180.15;
 helo=sender6-op-o15.zoho.com; envelope-from=me@ziyao.cc; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=ziyao.cc
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=ziyao.cc header.i=@ziyao.cc header.a=rsa-sha256
 header.s=zmail header.b=bkv43n9v
Received: from sender6-op-o15.zoho.com (sender6-op-o15.zoho.com
 [165.173.180.15])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 3223A40098
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 18:20:33 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=bkv43n9vl/UOiAG4Efi6MoOKAhcooZMmOtP/W3SpdlVjkrP1yAh7txrhuN0Gl8DlSHtopzv985Z2HZDnoPOxztCNfsgqpIUzFAspazPmCI+tRKfCHCdKzBKGOn3jiN5kEImJrE++/8sQzaORv9cQlFKaAcvfRORioCxqLJHDtqA=;
 c=relaxed/relaxed; s=zmail; d=ziyao.cc; v=1;
 bh=nT4x04ExudUAAwaFzPLlYhFy/DeRXy8drxslrh0di+8=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797963606649395.8387333178183;
 Tue, 22 Dec 2026 10:20:06 -0800 (PST)
Date: Tue, 22 Dec 2026 18:20:00 +0000
From: Yao Zi <me@ziyao.cc>
To: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>,
 Yao Zi <me@ziyao.cc>, Leo Liang <leo.liang@sifive.com>,
 Yixun Lan <dlan@kernel.org>
Cc: Tim Ouyang <tim609@andestech.com>, Tom Rini <trini@konsulko.com>,
 E Shattow <e@freeshell.de>,
 Troy Mitchell <troy.mitchell@linux.spacemit.com>,
 Guodong Xu <guodong@riscstar.com>, Raymond Mao <raymond.mao@riscstar.com>,
 Hiago De Franco <hfranco@baylibre.com>,
 Michal Simek <michal.simek@amd.com>, u-boot@lists.u-boot-project.org
Subject: Re: [PATCH v5 0/2] riscv: Add an FDT fixup for M-IMSIC/M-APLIC on
 AIA systems
Message-ID: <ayq_UPn6A62bl-S_@pie>
References: <20261209-mimsic_maplic_fixup-v5-0-5d363ddeb328@oss.tenstorrent.com>
 <CAEev2e-nPjJqnv7txN9Jt5pppcZmPy08tWcFapNMvErHf9A6_w@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAEev2e-nPjJqnv7txN9Jt5pppcZmPy08tWcFapNMvErHf9A6_w@mail.gmail.com>
X-Zoho-Virus-Status: 1
X-Zoho-AV-Stamp: zmail-av-0.2.28.1.5.5/297.951.36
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

On Mon, Dec 21, 2026 at 06:27:56PM -0600, Anirudh Srinivasan wrote:
> Hi Yao/Leo/Yixun,
> 
> On Wed, Dec 9, 2026 at 10:36 AM Anirudh Srinivasan
> <asrinivasan@oss.tenstorrent.com> wrote:
> >
> > This series adds an FDT fixup to have S-Mode U-Boot mark the
> > M-IMSIC/M-APLIC nodes on AIA systems as reserved before passing the DT
> > to the next stage. This fixup is behind a new Kconfig symbol
> > (CONFIG_RISCV_AIA_FDT_FIXUP), disabled by default. This symbol is
> > enabled for the spacemit k3.
> >
> > Signed-off-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
> > ---
> > Changes in v5:
> > - Add a Kconfig symbol RISCV_AIA_FDT_FIXUP that the fixup is behind
> > - Enable this symbol for spacemit k3 by default
> > - Drop E's Reviewed-by because patch has changed a bit
> > - Link to v4: https://patch.msgid.link/20261203-mimsic_maplic_fixup-v4-1-41acf30f9b68@oss.tenstorrent.com
> >
> > Changes in v4:
> > - Mark nodes as reserved instead of disabled
> > - Added blank lines for readability
> > - Check if APLIC/IMSIC nodes are enabled before reserving them
> > - Reorder node disabling blocks so that APLIC-only config is disabled at the end
> > - Checkpath warning about fdtdec_get_is_enabled() can be ignored as we aren't modifying
> > the live DT that u-boot is using
> > - Link to v3: https://patch.msgid.link/20261119-mimsic_maplic_fixup-v3-1-e028e28fb958@oss.tenstorrent.com
> >
> > Changes in v3:
> > - Reword commit title to say M-APLIC/M-IMSIC and drop references to M Mode to avoid any confusion
> > - Link to v2: https://patch.msgid.link/20261119-mimsic_maplic_fixup-v2-1-e29e04bf1b76@oss.tenstorrent.com
> >
> > Changes in v2:
> > - Rename riscv_aia_mmode_aplic_imsic_fixup to riscv_aia_mimsic_maplic_fixup
> > - Drop most references to OpenSBI/Linux in commit message and just use M-mode/s-mode software
> > - Link to v1: https://patch.msgid.link/20261118-mimsic_maplic_fixup-v1-1-52dea8f39779@oss.tenstorrent.com
> >
> > ---
> > Anirudh Srinivasan (2):
> >       riscv: Mark M-IMSIC and M-APLIC nodes as reserved in DT passed to next stage in S mode
> >       riscv: spacemit: Enable AIA FDT fixups for k3
> >
> >  arch/riscv/Kconfig         |  9 +++++
> >  arch/riscv/cpu/k3/Kconfig  |  1 +
> >  arch/riscv/lib/fdt_fixup.c | 95 ++++++++++++++++++++++++++++++++++++++++++++++
> >  3 files changed, 105 insertions(+)
> 
> Since this patch is for the K3, I was wondering if Yixun could take it
> via the spacemit tree.
> 
> Could Yao or Leo Ack this if they think this okay?

This makes sense, but I don't deal with pull requests thus cannot make a
decision. Let's wait a bit for Leo to show up.

> Regards
> Anirudh Srinivasan

-- 
Thanks,
Yao Zi

Meow-mrrp-mrow, I'm a cat.
