Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E20D3606A32D
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 13:58:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=SkEkfUul;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=X442I5lw
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C51CC81169;
	Thu, 10 Dec 2026 13:58:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9IbzdNsnIqoh; Thu, 10 Dec 2026 13:58:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0B67681183
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796911082;
	b=OCRz97pqUprrMWXOgHnjjjBNVN7W+yzISjlvfmoN+zZlTeGTlHnROVrmat8eceKsTM2c
	 Uvx4sveuE6xB8uR13+g6jjEjLg/8yg17ogSo+ArWYPtvgqFjHvFeDQaqMum9hRxGc/DRY
	 524LeKWWO8kdvcYUKsJm4vglxGWxacihP0+MBGIFistzH1x+Kzi/JqAk2Ce/54/NfZEyN
	 x04MkNjYYwKesnyO+A4T3neHJm2cL7Ee0usA2lShY377mprNKcnzMFB0ZBq5ipELEsXGD
	 MwaJukWRfEUObfq83OFnVdBWA5L4Pswi6y2Aou3ir6i98jG1iPu6a5Lyb3M6LriA2NQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796911082;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Clacks-Overhead:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=mL4BNPzA/H5/aJ5EuopsGKj4OqKvC8sErjj0Q6hyiJc=;
	b=TaAxAWy9fmEANapXZQL77O8663WP+HigbJUlqQsq3Q/cs+PkvRis2CinwN/P6kd71PVq
	 E3ONnlyxCc/XPD4SXcDodFhLdUNA3VtxFeR1dipqA+2Hd9aJWEiEYjt8lxGWjTnZLeG2B
	 vkT7d87jEx70OA0JViW6ywt2Iov+yHhkXsf82h5pI7RJDv2pue1BY2Womba8VAyZNp+OR
	 EqzGuQW+Bd+yvzwq/uW59lN4ZZFMZiR1Ag/UTny9f1/0NlF9TxG94mZKUwA/0cAqc3z//
	 hF0z4WgZAg26XMj8XcFNPqEYh244gWwWrwQP9UL+kbPR6SF7+YOG1RB5ifXUHw/hqoA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=konsulko.com;
	dkim=pass header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=X442I5lw;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796911082;
	bh=mL4BNPzA/H5/aJ5EuopsGKj4OqKvC8sErjj0Q6hyiJc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=SkEkfUulFWb3ls1RSpGLjVbLbhBB05HGJHT8IDAp1+Pp8N6K2Uexo7qFltvVgF8/B
	 JlKN6h/5OQ0QDd5nywFSYWO7lGYuJ1FIJpDLbnVy7MITNddRcFM6NTnG4kLTmp2QjW
	 PO0NvShZtFczff4hieO9zNPgAB8llw3ajFPzC/hpus4ud/lkzhlnUAQA5hoM4sdWXM
	 3FCQEZPaczRytHh07dk5JRBvMM+IsCMuewBxN1DIaL+PipYNd3ORnnGG+MVlsWRHHU
	 cru+B14Lgj85/r0f76yYluRSLCGA/wX26QHRAeh71iS7AcrcUHGz/oWHLv0zY9Vzwx
	 uCv6JJX2hZkug==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0B67681183;
	Thu, 10 Dec 2026 13:58:02 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 24A2F478
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 13:58:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 0A81081183
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 13:58:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qcq_YNZElhoD for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 13:57:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 257F581169
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::22b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::22b; helo=mail-oi1-x22b.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=X442I5lw
Received: from mail-oi1-x22b.google.com (mail-oi1-x22b.google.com
 [IPv6:2607:f8b0:4864:20::22b])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 257F581169
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 13:57:57 +0000 (UTC)
Received: by mail-oi1-x22b.google.com with SMTP id
 5614622812f47-57148b8ec14so815140b6e.3
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 05:57:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1796911076; x=1797515876;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=mL4BNPzA/H5/aJ5EuopsGKj4OqKvC8sErjj0Q6hyiJc=;
 b=X442I5lwkB+tjXntWKuUyitXBLOn1aCDqLw6lAYchy04t9DlEmIKrsCXrpVROCrr1F
 fRy6170Asu462oeUFP83MpCrKICNDrv8cP25CARgzwxdpFw+e87hxvfDEd7e80ajtwOU
 jxRujrtPnhjTQRFEYNIX2qNz7PWzi3cxB1NRs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796911076; x=1797515876;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=mL4BNPzA/H5/aJ5EuopsGKj4OqKvC8sErjj0Q6hyiJc=;
 b=J8YPuqERyjNKi7g5LrVI+nT2gn1LwgRv+zRS0Y+VyVspMgrDsLxQkhCzYgYV58Idg4
 hYH3bY7C8O7oF1zwnQwfK+RdpbXpIlJFWOg1dfRjB+X3syFuI0iNY/tqMtP5GVY8Qj+q
 qCUT7pF90edrnbAfQvbPnrvU0n6DHniKuTOTCpyWzX6PKbXbowimK5qR94bBW5htLIfL
 6VLB7s5UmQT7W2MGmIY4hdmFNpva80I9RgqQeQRQ4J7mSmjSzD9RmRRS0GcGIIlJEDXd
 lSqxImMATyWQ0w3DofYNHwiprPqwTnwiDG5nKevs0QAF873IgIjiato/TjLCDR2P3eRj
 Yo/A==
X-Gm-Message-State: APuU4Z+cldqt2g5dupcU9Zu1NVUT2z5wMkD+zUyy6JWm/Q8V/CvgTeCm
 h+6RLjncHI31jvncdqmEiPuikbhCFEpgXCzVD3esy3PXZNtUOX6Xo2O7+Rud+k7TtM4=
X-Gm-Gg: AZFdTZe8WoI8qAdj9a9tPAWcuaEUy0a4T6m+O10eJljFpCNU8UkoPyftShZcFXZ5BY3
 AYOwe9o3NbgYu8NcyKHFw32Zktu9Vlt4ZHL0G381GkG6r96kts74v2wgCXe32VStLvDuX9R1yMF
 PvIvyzpcMfcXA9bXlRl6a0XsB6T0tC2T10GZiCpRVi5aw5LsFwkc/zz4I+R/DhV6bYTDrC55zmg
 RvbKlVPZLA56n9gNk3if+SA3A/XnlmGjKHadR6emp7CKZikvgd1/2PH/s7uBKraUPw5rzv1ta0Q
 W4cK4yLwTH10vVVO9a5VgvmvZDnLbVbhPnHTRCHXnrXTkhc06dCT6hVte4QmYYAYUGuc9HlGroG
 C+fViVJgyN4lgA5jnJOi5o9mOmIrItAs9I2ASxe4DQAPFywKJrJdg2Wgd1r+nvsO7ZmQ3gaqgQ6
 3ecocHBi2l2KCk1sdE2qXA89pZC1oCtjGLMPNbN+1flRM2+ynLO4rSTxDgzK9pjDf8x31+N0veM
 OjbNim398nzwjdx96zOQ9pjbLtoxfvKj9bB3dqLYW+VHpF0iHPpiXZnNZB/QIpJtqGGQw8VEe2n
 B5pvvQEFh5TCYj/mGJvztB4dz9F5S4igNg7kVIKFURNZeQ2FIig2fDppQxoIBWh2WIsnAId13yO
 cYGgZfyStj/M+WPU1RoBlBaWoxCvl7nx8KO0x79D2eZgcBXR0RSHnt2g+IvpAMficOAzcMweNhm
 zzqkqCs3lH0dJUml+Mt9qnJuAeTpBMhzo=
X-Received: by 2002:a05:6808:302a:b0:53a:65aa:152e with SMTP id
 5614622812f47-57f93eb420fmr5230621b6e.35.1796911076235; 
 Thu, 10 Dec 2026 05:57:56 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 5614622812f47-57f960d276csm3856500b6e.17.2026.12.10.05.57.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 05:57:55 -0800 (PST)
Date: Thu, 10 Dec 2026 07:57:53 -0600
From: Tom Rini <trini@konsulko.com>
To: Marek Vasut <marek.vasut@mailbox.org>
Cc: u-boot@lists.u-boot-project.org,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>
Subject: Re: [PATCH] arm64: renesas: Reduce size on Renesas R-Car Gen3
 Salvator-X(S) again
Message-ID: <20261210135753.GZ3176972@bill-the-cat>
References: <20261124142648.947401-1-trini@konsulko.com>
 <3dc6575e-792a-4e51-83fa-fcb64ff880c5@mailbox.org>
 <20261124182201.GU3176972@bill-the-cat>
 <20261208200442.GT3176972@bill-the-cat>
 <f9fe0cf2-03de-466e-9d06-5a57fcd6f45e@mailbox.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="s8eXHxgC8kHKU9Xb"
Content-Disposition: inline
In-Reply-To: <f9fe0cf2-03de-466e-9d06-5a57fcd6f45e@mailbox.org>
X-Clacks-Overhead: GNU Terry Pratchett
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--s8eXHxgC8kHKU9Xb
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 09:15:44AM +0100, Marek Vasut wrote:
> On 12/8/26 9:04 PM, Tom Rini wrote:
> > On Tue, Nov 24, 2026 at 12:22:01PM -0600, Tom Rini wrote:
> > > On Tue, Nov 24, 2026 at 03:51:32PM +0100, Marek Vasut wrote:
> > > > On 11/24/26 3:26 PM, Tom Rini wrote:
> > > > > To save even more space, as it is an issue again, disable the exp=
anded
> > > > > help text for commands.
> > > > >=20
> > > > > Signed-off-by: Tom Rini <trini@konsulko.com>
> > > > > ---
> > > > >    configs/rcar3_salvator-x_defconfig | 1 +
> > > > >    1 file changed, 1 insertion(+)
> > > > >=20
> > > > > diff --git a/configs/rcar3_salvator-x_defconfig b/configs/rcar3_s=
alvator-x_defconfig
> > > > > index 50bfa1853241..3a51886fcf2b 100644
> > > > > --- a/configs/rcar3_salvator-x_defconfig
> > > > > +++ b/configs/rcar3_salvator-x_defconfig
> > > > > @@ -31,6 +31,7 @@ CONFIG_BOOTCOMMAND=3D"setexpr dloadaddr ${loada=
ddr} + 0x200000 && setexpr dloadadd
> > > > >    CONFIG_DEFAULT_FDT_FILE=3D"r8a77951-salvator-x.dtb"
> > > > >    # CONFIG_SPL_SHARES_INIT_SP_ADDR is not set
> > > > >    CONFIG_SYS_EEPROM_PAGE_WRITE_DELAY_MS=3D10
> > > > > +# CONFIG_SYS_LONGHELP is not set
> > > > >    CONFIG_CMD_DFU=3Dy
> > > > >    CONFIG_CMD_MMC=3Dy
> > > > >    CONFIG_CMD_PCI=3Dy
> > > >=20
> > > > Where did this show up ?
> > >=20
> > > When merging the rc3 tag in to the next branch.
> > >=20
> > > > I don't want to disable longhelp, that is a really bad user-facing =
change.
> > >=20
> > > I disagree. I'm not sure there's a case where users are relying on
> > > longhelp and don't have access to the internet to verify syntax of
> > > something. Your DFU patch also resolves the issue, so I'm happy to
> > > reject my patch.
> >=20
> > So, with trying to merge -rc4 to next, we hit this problem again. Maybe
> > lwIP needs to be turned off on this platform?
> Why is the S-XS growing so much in such a late rc ?

It's an interesting question. It's not growing in main, it's growing
when re-synced back to next.

> And no, I very much do not want to turn off LwIP on this platform since I
> spent this year repeatedly optimizing the size of exactly this platform to
> be able to turn LwIP on consistently on all of the R-Car. And for some
> reason, the platform keep growing, without gaining any new functionality.

OK.

> Maybe this growth needs to be stopped or better controlled, instead of
> removing functionality due to out of control bloat ?

See, that's the problem. There's not some uncontrolled bloat going on.

> Alternatively, how about landing the RELR support from Ilias, then this
> problem goes away as the S-XS size drops by about 100k ?

That's probably going in for the April release. It wouldn't help here
because it can't be enabled on platforms with EFI Loader enabled yet,
but he's working on that for the next posting.

> Otherwise, I can take a look, but earliest on 2026-12-12.

I'll turn off the help for now then, until you or I have time to dig
deeper in to what's going on, so the next branch isn't just blocked.

--=20
Tom

--s8eXHxgC8kHKU9Xb
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCaxqv3gAKCRAr4qD1Cr/k
Cv4bAQDnKRaTUb2NYR73ko0fCnSn6e5z9vZQOdiabTJF/fIg+QD/Z7j1ocJI7Ulg
68JPpfrwNfLMPiOmAth45pv3JjgwPgo=
=nlHR
-----END PGP SIGNATURE-----

--s8eXHxgC8kHKU9Xb--
