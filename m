Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74B38606A323
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 22:36:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=wvg5C/Oy;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=da9z7whl
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 30CD58226A;
	Thu, 17 Dec 2026 22:36:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4pfoZ4Tw9k1Y; Thu, 17 Dec 2026 22:36:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 347628225D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797546978;
	b=Wc1wpYgvsFL8pQhEcoA01eBx+rgdZhjUXDbRRL+Yuwk4MYcaBV/uLu5QjsTcGPtXdGXg
	 iVkw6ZRJp6TwZXX5xGILVlMcroS84+pkPOpHlJ6qeHvsYNJVSAMwA+9YYIpGQLS8RcghK
	 Mg05CjqmXHw8I5DBXB/ceq77b8vRnsjF5i/KrPopIfuqQlILWK0etM0I+ILrNkkkOag2C
	 U4UdngLSVuh2u7h5CLHE9E3lhjNnGpkCvjOjhCjRqjzpAiIWedHW7IEbCLNZqFAblvpQf
	 ITyZqpOWa57eArv03HW8MxZhwooC7KhgIVq+LuknsFhEaPfk4BIDCTkirfMocJJ0t4Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797546978;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Clacks-Overhead:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=w3PM8XehKbZuxjV9FRXmZb2hQZubBDG2JE2BwyoceWo=;
	b=A6QlTP8bnSi8UTQEb3aFRq2dwyYyCeU6uo76K530AqGzHToQdy2QBGVhmD3VvwO01kTy
	 g7dpGXIhcWBGWyEFZ51+nX4RVL6y2IOD/Ajj/5tWJHGsvn0058Tl8wu6hwV1FCdt9+1a1
	 f4NhbUhB63KTl1frbdc8votLHiFhK7Xde0eZIFqML0gQ/YCAHi0u+X6zuqRD/CgmgxPoX
	 gpnWPH7wh17VlADpSOlnHW0LmL4sMyd6EPbNYVS0wDEBQkSBO/4nNaVFXpG5QqXXNtxvO
	 VVTXFnkYyr3F6za1UWorL1u7ZLPR7q8LnvYcfHIRHXJkazgND5mWx9VVI6t3n7cPxGQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=konsulko.com;
	dkim=pass header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=da9z7whl;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797546978;
	bh=w3PM8XehKbZuxjV9FRXmZb2hQZubBDG2JE2BwyoceWo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=wvg5C/Oyd6W75VQxXcu+/Ok/rrsQ2RfG6owFayZkFFem5mhxMAlvyW7Csradmtf4w
	 6XcYwQWIXBl9IDc6J11UpPUhlrfGCB5MzOqtvjhCz9teA1QWE2H25iBi/F4EADa2fE
	 OusNP8Qt2Bm4mCOTb9yt+TOMRMmh7+z1IN1raYoOMDLsTZI5npPiS9/BjNxEXWeyy8
	 6lzrkv1o9u6FRUGRye3mH/BQ9gjyZflwuz6GaZ0mosGOG2aId/bf61C6i8Cm556+3J
	 TPEFJ+E751VJ3Om9Fiud2I8oFmHyk/uhX2k0+Efy8m/lbImKKDsJ0tLZo+DSnqqQFW
	 jf91VgO+7F1nQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 347628225D;
	Thu, 17 Dec 2026 22:36:18 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 4B7F81BF
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 22:36:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 3089D8225D
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 22:36:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vzfpnG6LpXF2 for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 22:36:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 210E98225B
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:31::a"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2607:f8b0:4864:31::a;
 helo=mail-oo2-x0a.google.com; envelope-from=trini@konsulko.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=da9z7whl
Received: from mail-oo2-x0a.google.com (mail-oo2-x0a.google.com
 [IPv6:2607:f8b0:4864:31::a])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 210E98225B
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 22:36:15 +0000 (UTC)
Received: by mail-oo2-x0a.google.com with SMTP id
 46e09a7af769-86628f432easo498510a34.0
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 14:36:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797546974; x=1798151774;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=w3PM8XehKbZuxjV9FRXmZb2hQZubBDG2JE2BwyoceWo=;
 b=da9z7whllvUJaQABfAeA4gcz/dvawyfWY95vgY1Pic0KoCCRE2mDBetjIJl+Ihqp07
 6/UiHVK9s/qx1a7NxK6uFo4MUofC13ebt6COFIDnjKgS7M1JNMK5n16YWE5QHDukQiep
 RsNmLFcUUECo+geDNE6QUxfLOFXdLAY9i1ZHo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797546974; x=1798151774;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=w3PM8XehKbZuxjV9FRXmZb2hQZubBDG2JE2BwyoceWo=;
 b=d1ggusphJtBFIP3jtm6SsNXnY724h7nA4ayyyh+9BULuLIvZOF4vBxs2r7Rj78wrmI
 jIHjlQoAyzlDlaUXTkinEDjVHlW6kdfIZl95GTOjLpEGdSIxiLQuGTitU472HDqRrm7O
 lqgtP8D7hoq00G1K/ePthWNPC4g4+qGXRmyCBhSy0SYNxlgQDTfxeyuN/20p7bp/MOtJ
 /ycuQ2dfnrY1M1/rsORy1xJCE7yPTbNGqHDBWMVR5bnNKiejmUxdKvIty7Vr6H/xhHi6
 D1y32ZksKNzyyCReiQUZ/lb4ePhX8Sxo5298saHpZ7LsMCyKb1IbYus39SILVAcXzEVQ
 WFWw==
X-Gm-Message-State: AB4q+uHBxg6WAgwgVak6tru2nGvEhxBnqaHdCE9K6bmeDOdmgcw1NEPS
 L8ubNrjVbxQsoAEHzhoTWX8dQNyT81pf7HU90Fqz3iMDO1AMNaf2KrKunqXLedUzhSE=
X-Gm-Gg: AZFdTZdrXDMLTjyfJLMdGAn/KJrE3ZBIjPffoYNX44AB5koFyZJYkuYLskdO6HWCCMX
 8khw87LrAw0bWsP+cS60nRlqwir27vnKcCgmewdOktO2Y8dMY6u/ch7YO6t4PzAmzAA8RFny7q0
 T6FTOCsKA6N6cZ40AXcf8YdqeCxvxGahWXKGXwG9nPS5oFX2UyLDbn0Z03bdUtVYLDnn3pzd4XC
 IiAs6jt7r63mCwieb9mZJoqSLnoawaNI5PY4rm7A81FQxQZMi5frIr2U1RudjdnVkjKfLaOOdB1
 M5OEcjSEYVl5BB+ruIH1TgPs63S2j80UTSJVdV7pCtU471eZuiVakXtx1nAMKfBlIcjP8C1lvFY
 DqrIiVE85Zfu3dg/GHy544HEfvMntB2RNkvmkdxEW/ZxTxL9juUiwAbHJ8X9a9+Zo5x0P+t+ocE
 Gue2qvHM/5mYT8XZDJODwDWtebYb/XW57MBWypV2lWcYVgl7d4mjkbBzbhNH951oBXQFJySPbN0
 KIUbK9vDp4BKnJrruYBUVAMZQnD2aUfIhEcXB+bKtm3Vi7PzL2I6lnxpomuV1VYEHewTcZfJf52
 Fyy5aWrB2bkEK74sYjpxCjH8AtxZDq1EQeL57rCdc9imp1MzoDly3FGedjcn2ejL6sEyy+QfeMI
 Csp42OC6aMez2uNsTDr4JYJGRUhiA3DY2SSJveJfr2aWON2Mst+eX/ttTkJBv0cQeWP8RCL+HW+
 v2lwTUnpW5SvM0MT4cnHmICFSxk927rCPokRpNDpX3dxY2NvyPseou
X-Received: by 2002:a05:6830:2685:b0:862:ca2e:91a6 with SMTP id
 46e09a7af769-866305031c2mr2675303a34.19.1797546974652; 
 Thu, 17 Dec 2026 14:36:14 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-86596146f07sm9885133a34.5.2026.12.17.14.36.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 14:36:14 -0800 (PST)
Date: Thu, 17 Dec 2026 16:36:12 -0600
From: Tom Rini <trini@konsulko.com>
To: Aristo Chen <aristo.chen@canonical.com>
Cc: u-boot@lists.u-boot-project.org
Subject: Re: [PATCH v1 0/4] cmd: pstore: handle the dump records as Linux does
Message-ID: <20261217223612.GI3263933@bill-the-cat>
References: <20261128074801.11306-1-aristo.chen@canonical.com>
 <20261217221928.GA1236623@bill-the-cat>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="jru5CkzrTjZfZBHl"
Content-Disposition: inline
In-Reply-To: <20261217221928.GA1236623@bill-the-cat>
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--jru5CkzrTjZfZBHl
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 04:19:28PM -0600, Tom Rini wrote:
> On Sat, Nov 28, 2026 at 07:47:36AM +0000, Aristo Chen wrote:
>=20
> > The dump records hold the panic and oops messages of Linux, which
> > compresses them by default. pstore display does not show a compressed
> > record, and pstore save writes it as it is, to a file whose name ends
> > with .enc.z. This series decompresses these records in both commands,
> > after a fix for the names that pstore save gives to the dump records.
> > Each change is followed by tests in test_pstore.py that fail without it.
> >=20
> > Patch 1 names the saved dump records after their zone, as Linux does
> > and as pstore display dump <n> counts them. pstore save numbered the
> > records that it saved instead, so a record got another name than in
> > /sys/fs/pstore when a zone before it held no record, for example after
> > the file of that zone was deleted there. Patch 2 saves two records with
> > an empty one between them.
> >=20
> > Patch 3 decompresses the dump records with zunzip(), into a buffer of 3
> > times the zone size. This covers the records of Linux 6.6 and later,
> > which only compresses them with deflate, and the ones that Linux 4.17
> > to 6.5 compress with their default algorithm. The buffer is large
> > enough for the text of these records since Linux 4.20. The commit
> > message has the case in which an older kernel needs more, and the
> > kernels and algorithms that are not covered. A record that cannot be
> > decompressed is handled as before, which is the case of all of them
> > when CONFIG_GZIP is disabled.
> >=20
> > Patch 4 checks a record as Linux 6.6 and later write them, one as Linux
> > 4.17 to 6.5 do, a record that is not compressed after them, and a
> > record that reaches the size limit once decompressed. It also checks
> > the records that must be kept compressed: one that exceeds the limit by
> > one byte, one that is cut short, one with the zlib header of Linux 4.16
> > and older, one that does not hold deflate data, and one that there is
> > no memory to decompress.
> >=20
> > Patch 1 is a fix, and could go to main with patch 2. Patch 3 adds a
> > feature, so the series is for next.
> >=20
> > Each commit builds for sandbox, sandbox64 and pinephone (arm64), and
> > cmd/pstore.c builds without warnings with W=3D1 for these and for three
> > 32-bit boards: r8a78000_ironhide_cm33, rpi_4_32b with CMD_PSTORE
> > enabled (64-bit phys_size_t) and tbs2910 with CMD_PSTORE enabled
> > (CONFIG_GZIP disabled). The last two also link. All pstore tests pass
> > on sandbox.
> >=20
> > I also ran both commands against Linux 7.2.11 on QEMU (qemu_arm64),
> > with dump zones larger than the record size. After an oops and a panic,
> > pstore display shows for each dump zone the text of the
> > dmesg-ramoops-<n> file that Linux has in /sys/fs/pstore, and pstore
> > save writes files with the same names and contents, to the host through
> > semihosting. This still holds after dmesg-ramoops-0 is deleted in
> > Linux, which leaves the record of the panic alone in dump zone 1.
>=20
> This reliably fails on arm64 sandbox:
> https://git.u-boot-project.org/u-boot/u-boot/-/jobs/181856
> https://git.u-boot-project.org/u-boot/u-boot/-/jobs/181855
> https://git.u-boot-project.org/u-boot/u-boot/-/jobs/181788

OK, the disk full ones I should have spotted first, but,
ci-aarch64-runner2 is one of the OSU OSL runners and doesn't have the
general disk space problem from being shared with other projects.
Re-running again and
https://git.u-boot-project.org/u-boot/u-boot/-/jobs/181933 is another
failure.

--=20
Tom

--jru5CkzrTjZfZBHl
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCayRj2AAKCRAr4qD1Cr/k
ChHoAP9nf9Rnc5ZdgI1SC5kxCkbR3nLQvjKQ1j6agMWac99k1AEAqnPuxIiQsRzD
47tCDnrD9zKeoVmOw03F9Zgf4m3v4Qg=
=GwcX
-----END PGP SIGNATURE-----

--jru5CkzrTjZfZBHl--
