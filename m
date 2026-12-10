Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31503606A335
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 14:06:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=AYlSQAjs;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=PdNere5h
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E075060A69;
	Thu, 10 Dec 2026 14:06:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uFIzyxMedPrT; Thu, 10 Dec 2026 14:06:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E9D35608BB
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796911613;
	b=mqmPjBZtqrANZjk32oJyWmuN3DFBro9Fp+/i0A9mlJzOhNcFcl0e2zJ5zWRYdxhjPc3W
	 sEbBqDwvrc8I9ivK6H64v/laZ76A/Il3EVF4cOA5XV7+aN7aduuJ4U44SOHJ/SSJlBHVi
	 y+N/K2Lq3O9vEQRiPkx7cYmMRIGC/8m+4r9zIj0LbfXk+Jk0oGAmmfnk96rJ0COah+Yzc
	 qWonrXPThsJH25ooPOO1hBN5bLkd14o1k/Jisq/eOEJD6urBvQdCKAyYtrw7w8wPWSrIG
	 M4GAQEMOcSp4xi4L5h2uLj+K6QJqRP2rjDsT4Uz6tFIxqmX9QQWfcmuQm1Ur04Y+b5A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796911613;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Clacks-Overhead:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=BC+D6MACDFH4Db286u0+VAyG37MTBhivee9967HgoNM=;
	b=m4/OOWGLfcBSo7x3pXfJP/hTevbddX4lVew5QgWuALWRXnEsfpwcqIRWKulGBHM6a+ng
	 tQVHm9h2PnEXWHY9EDCBdvwZDVYHSx6BkOozUZofGVDTwRNAdRT2pNnuyQI7rqAgUabfN
	 cs9kqUngvKYQuysD8x0ZBVbLSEBxmKDM1UN6GkQENGGAmBzcBSUPx1/m3HNlFulMQIBiU
	 y6x+M7tHADsKMn4NrQc6vXbhYvPjISB30R8M+pW3apxuymLtV68fFuauAQsN3PYGsxCpe
	 ZG/MNFpRgyr39ez0How5aa9mIQHUdY9P3JXPZYVMVa0U2Qkx5E2qurVgsQB7R8jeSSQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796911613;
	bh=BC+D6MACDFH4Db286u0+VAyG37MTBhivee9967HgoNM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=AYlSQAjsaWZJGqtG39HkE3amcCw/kESJA+cHzKxJOOv7mIk5k4Aty5CT9JBITtf6m
	 SK43UtGTq4Ow8kaIi+kT6gKc1SAIjECKS/KKnw4ye+4dEhLJkVHei1qxyTPP5Uapgk
	 Yli1XxiyD2uYcTD2Bb1hdmx3ZXk7fXiTah5KiS2X13qQGVels73V5muPWg1oHr4ch1
	 BMpaSsdR8eY/KuZypEzi4y28WobmVuVl5rw+lMxEhe/ags9NQRV7ez0BNKZrW5k958
	 F1Ps53i8BKNRveWXiC7hnmQjqnw0cujSL2/Qj70y5NxGmfmudPukA7Ug9ZI+TauqLJ
	 L7KbhF00jeqKw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E9D35608BB;
	Thu, 10 Dec 2026 14:06:52 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 85B47325
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 14:06:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 7701840119
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 14:06:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9ElQnY7uASvU for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 14:06:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org B1E4D400FF
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c2a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c2a; helo=mail-oo1-xc2a.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=PdNere5h
Received: from mail-oo1-xc2a.google.com (mail-oo1-xc2a.google.com
 [IPv6:2607:f8b0:4864:20::c2a])
 by smtp2.osuosl.org (Postfix) with ESMTPS id B1E4D400FF
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 14:06:48 +0000 (UTC)
Received: by mail-oo1-xc2a.google.com with SMTP id
 006d021491bc7-71c3e90bf4cso306442eaf.1
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 06:06:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1796911608; x=1797516408;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=BC+D6MACDFH4Db286u0+VAyG37MTBhivee9967HgoNM=;
 b=PdNere5hwfBFK+B91KNnqc/AnsydwCWNuxzhaQbM2K0TG9lfRi0c23weprzAhu5rUj
 koxeKTnAheTQSccbD7eG1AwbmQnaGTpLjqsP+M0mmjIknESPEeB53GkPjAvUZmGXX8F5
 NvAMMeQuFPENpvelyjy76fyCOsKE+MGp0BAvs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796911608; x=1797516408;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=BC+D6MACDFH4Db286u0+VAyG37MTBhivee9967HgoNM=;
 b=BRf3y2EQi3/83+boI6ud3HXlW21NGydMOu6j21LuvkUK5GZq8yMA1UqvO9LpCFtBls
 Hf3nhE4ss1a/NRpain9QktJwPX1VGtxmLWJJ6+AXf5dsDd+6KG5SOl3pVbWA164NiGXU
 uCM/RGhu6T9p1SHuyo3XDe4NdEKQf14jHcUGxw/zHwvoxWyQCC9FfkZQFXMaAb1Lyr+v
 aF//5d/wGKqZr5ZkDupFsMAm9V4dYxuocftAu2ZURH7QwLNtz3jTnXsJnTxYbJ1QzdAg
 ZVragXhyQiCVzeEOIuZFFicr+hXgKJYrjVtJ/SGlZfqxExRSpg04/VFfrux0oogTHgh6
 1OWA==
X-Gm-Message-State: APuU4Z/YduhjcWC0+QEy+x/Kq+Ref8GZb48iEdM6/fiy2PI2iJax1jmr
 94qnVwn+dMOwyZ2G99TXX43keRDSoe4Z2RGHSSj6yFaDdPFR1qzWVLixcs0bEexbYqE=
X-Gm-Gg: AZFdTZe20IaVPNQ4Zn8t/cGZO3BMkV/EKhp/OMHI3uThCR1ex2TjHVUY/ELqBWKHS4a
 64ht6nJT4nu60r3yDKScu41/2DVk3KKjnQ+fG5Svk8+5XiTWnoz5Fkk5UwqG7F0kl87d/O5bSbN
 ej5cpqbvTmv9BJyvpnTpFnPOACM+0kNLzbCZDTXu1P04zXBb5mWGxk145X4GgGouVLS+PYuymtA
 Xscnxtv8nDi7QCRtwFoePVcH6Qyrnz/ZRxOR1qSt9vo1AxC5DfGdFDigk7gAX0iKr9dEaZw3gLS
 eMUnyajI8O5Q+6YYxBbdT26Ga2D6dnQvUZTO4N5PHs2IIL+TOEirxMirdKAKapVsLP3zK+z+aWs
 bur+ExotVuqcuzRrhfaBVnLX/t3ybhAt2M/8MXp3cGvKgR8eh9ZpARC8U3lhxLpj029MJI3X71I
 mjaV7FxEhvXCkJ/6wHQMvB1QIOEConT26HzrpGqgIJC+a7DArOBRs/hUk6BvTcWVhMK3JCtmNav
 iMEnTtoves9q4OY/8Mo+CWL0b4dA9S74KaykXUhgfIJMWO8Xi2IvCZdQvra5sQIc313enH+kbk8
 t/2SEu2xplCX2bKJte1NnhpF4HPXH3kHeRgZBlOWxLKdpbHykEBpdJbqGPqfOoTy5TGLHn8a+U5
 QyBWwnND/SrBp1cTI0HZDDmvBGyHCD9OVeSKcu7XelcDbFc6J2Vm+73adVoynZXFfGswHmlL2nw
 sqhg0bbbO0QWZiNCP2+AP7c4Qs2Fcbn8w=
X-Received: by 2002:a05:6820:f012:b0:71b:cf7c:6065 with SMTP id
 006d021491bc7-71c29b8947emr4515229eaf.19.1796911608093; 
 Thu, 10 Dec 2026 06:06:48 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71c2ac68b6esm5190564eaf.4.2026.12.10.06.06.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 06:06:47 -0800 (PST)
Date: Thu, 10 Dec 2026 08:06:45 -0600
From: Tom Rini <trini@konsulko.com>
To: Marek Vasut <marek.vasut@mailbox.org>
Cc: u-boot@lists.u-boot-project.org,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>
Subject: Re: [PATCH] arm64: renesas: Reduce size on Renesas R-Car Gen3
 Salvator-X(S) again
Message-ID: <20261210140645.GA3176972@bill-the-cat>
References: <20261124142648.947401-1-trini@konsulko.com>
 <3dc6575e-792a-4e51-83fa-fcb64ff880c5@mailbox.org>
 <20261124182201.GU3176972@bill-the-cat>
 <20261208200442.GT3176972@bill-the-cat>
 <f9fe0cf2-03de-466e-9d06-5a57fcd6f45e@mailbox.org>
 <20261210135753.GZ3176972@bill-the-cat>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="aWMU0YubLz4doCZL"
Content-Disposition: inline
In-Reply-To: <20261210135753.GZ3176972@bill-the-cat>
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--aWMU0YubLz4doCZL
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 07:57:53AM -0600, Tom Rini wrote:
> On Thu, Dec 10, 2026 at 09:15:44AM +0100, Marek Vasut wrote:
> > On 12/8/26 9:04 PM, Tom Rini wrote:
> > > On Tue, Nov 24, 2026 at 12:22:01PM -0600, Tom Rini wrote:
> > > > On Tue, Nov 24, 2026 at 03:51:32PM +0100, Marek Vasut wrote:
> > > > > On 11/24/26 3:26 PM, Tom Rini wrote:
> > > > > > To save even more space, as it is an issue again, disable the e=
xpanded
> > > > > > help text for commands.
> > > > > >=20
> > > > > > Signed-off-by: Tom Rini <trini@konsulko.com>
> > > > > > ---
> > > > > >    configs/rcar3_salvator-x_defconfig | 1 +
> > > > > >    1 file changed, 1 insertion(+)
> > > > > >=20
> > > > > > diff --git a/configs/rcar3_salvator-x_defconfig b/configs/rcar3=
_salvator-x_defconfig
> > > > > > index 50bfa1853241..3a51886fcf2b 100644
> > > > > > --- a/configs/rcar3_salvator-x_defconfig
> > > > > > +++ b/configs/rcar3_salvator-x_defconfig
> > > > > > @@ -31,6 +31,7 @@ CONFIG_BOOTCOMMAND=3D"setexpr dloadaddr ${loa=
daddr} + 0x200000 && setexpr dloadadd
> > > > > >    CONFIG_DEFAULT_FDT_FILE=3D"r8a77951-salvator-x.dtb"
> > > > > >    # CONFIG_SPL_SHARES_INIT_SP_ADDR is not set
> > > > > >    CONFIG_SYS_EEPROM_PAGE_WRITE_DELAY_MS=3D10
> > > > > > +# CONFIG_SYS_LONGHELP is not set
> > > > > >    CONFIG_CMD_DFU=3Dy
> > > > > >    CONFIG_CMD_MMC=3Dy
> > > > > >    CONFIG_CMD_PCI=3Dy
> > > > >=20
> > > > > Where did this show up ?
> > > >=20
> > > > When merging the rc3 tag in to the next branch.
> > > >=20
> > > > > I don't want to disable longhelp, that is a really bad user-facin=
g change.
> > > >=20
> > > > I disagree. I'm not sure there's a case where users are relying on
> > > > longhelp and don't have access to the internet to verify syntax of
> > > > something. Your DFU patch also resolves the issue, so I'm happy to
> > > > reject my patch.
> > >=20
> > > So, with trying to merge -rc4 to next, we hit this problem again. May=
be
> > > lwIP needs to be turned off on this platform?
> > Why is the S-XS growing so much in such a late rc ?
>=20
> It's an interesting question. It's not growing in main, it's growing
> when re-synced back to next.

What did change, a bit later than I would have liked, but was still a
while ago now, is we brought in updating our lwIP tag, with -rc3. Which
grew everyone using lwIP due to upstream fixes and so forth.

--=20
Tom

--aWMU0YubLz4doCZL
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCaxqx9AAKCRAr4qD1Cr/k
ClRYAQC4bxE1ykaZSeLt6PKlyaVmZLsAlavAKbcjV14cVQU26QD/YjhP5ounvuBT
n6jRSMesr92K3IHj3ESnwpaKWfUD+wM=
=izRE
-----END PGP SIGNATURE-----

--aWMU0YubLz4doCZL--
