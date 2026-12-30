Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A0B5606A31F
	for <u-boot@archiver.kernel.org>; Wed, 30 Dec 2026 20:39:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=eoSlDMMd;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=sN0Kpm9P
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3BE85605B1;
	Wed, 30 Dec 2026 20:39:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 39vXeSMlBOEg; Wed, 30 Dec 2026 20:38:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 2F5D5606CB
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798663139;
	b=d9zr/XXzKAuE77IIp/mmcbZUhXhEuxQUmk5yyGjqoMHuICc8Ll87/E1d8J/gDDb6QsTF
	 QUedkLK1+yBZ1rSeKnhWPDkrjXlZ7+gLCfbzDjkTsrBtKopVb+Wh4jzPsC9VD2HdzZcVb
	 s0phmI4bY/ov13cXxWlrh8F6HBJgXNPKflWDcm3vU0JvOdETqsx4RsGJBrQYEa2Km3GNC
	 s4nn0Gf1o4foS7n2TDel/rnGBBA4c+IsueLhCdo4OlQp0tMnaP+g9k0e9xb7ZbpKvBSHA
	 srojTzWke9o5aBEJ+vrrbmz/fo/Wk9qFMmjx4tSQqZ8daXAj1svgIxlrVPl9vZ5um+g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798663139;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Clacks-Overhead:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=gZejWts3rN7lV+mN089h5pcgkFOJA3Ytg1SsCj1RRAg=;
	b=JUf6olqBnY4jgKfH+tggcRnaApaYp6KN6e0ZjoP2wCQpTckAMeFqNnhY0W2ORIH8qzr9
	 yjcBGt+UcyusIvhL2UQlzqzHiDS0xhfkWb3Amt8fILrCWtI7UoFMvODLbbGT7nIPpba6E
	 V7wnuckhox6nf+WjfV7KVGk2hcEDxzggG4crmB1A3aUBV0g3xUoyuSnyFJP7B0ynirrUZ
	 BpJ0KcIFVDSN5ba2VBO3QM1l1Ie6I1IgJbxCOl0bPxbJF1wCdvxztAOqHLYrb6yx1qdVI
	 VoA40d2nVPKbt6D7bzudJ/EKzfVqmAXJAepksapyqQHGX2Vwnq0HluQUryDRa8Kv15Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798663139;
	bh=gZejWts3rN7lV+mN089h5pcgkFOJA3Ytg1SsCj1RRAg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=eoSlDMMdGxXjhzyoeQlZ5RAt268HT5Rj3+or8BdIPShhZKNmYELdothEo8W1stTiX
	 k7qEdCpdnig9ASSHaVDXNHcfbDMcMxGGSe0GWjaiybqWOAiA6oobtzFQBZfUROJfef
	 9jBPanBbaxcqH+vjomD1MqQmgwnIP20i6QHfzViq+ZPypIvgcKmYPBm8ijC/vkMH8h
	 lrG8KTvVs5vuxG2uwEPzabUizFyiNrK7HrtMKm6oV6IPyK4e7O/uzXAa9a4BNRFvdm
	 MpFGIf6mCmjTRB2dUuIi2l3mqS2SRPeGI1ctmVvlzgJRLXgdtaYjzNJ4B6ZexepJjf
	 D0DodXLWatv0w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2F5D5606CB;
	Wed, 30 Dec 2026 20:38:59 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 72E17448
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 20:38:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 57600403AA
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 20:38:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UoObjMcLEIQi for <u-boot@lists.u-boot-project.org>;
 Wed, 30 Dec 2026 20:38:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 4E4014032B
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::332"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::332; helo=mail-ot1-x332.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=sN0Kpm9P
Received: from mail-ot1-x332.google.com (mail-ot1-x332.google.com
 [IPv6:2607:f8b0:4864:20::332])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 4E4014032B
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 20:38:56 +0000 (UTC)
Received: by mail-ot1-x332.google.com with SMTP id
 46e09a7af769-8665653f0b6so5346035a34.1
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 12:38:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1798663136; x=1799267936;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=gZejWts3rN7lV+mN089h5pcgkFOJA3Ytg1SsCj1RRAg=;
 b=sN0Kpm9Ps1BkaTs5neLByMIJe3me1kvDRdWJEnoSqz5HzOzCwm25dfN0OnYa/5vHA/
 f9r3HZhqyrokmTh9si87nZO14j7LxZmnyRIeuTzPqVD/uatFdENWr9KhCYYrOpE18Dmf
 mNr7eISLkgAbmKeSApp1HZO3mTEmyTKi10htQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798663136; x=1799267936;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=gZejWts3rN7lV+mN089h5pcgkFOJA3Ytg1SsCj1RRAg=;
 b=z9WWxc6aEWwy/49kDMo/jdq4crfhVnMM86qgGkC6tJmdzDBXRUB0IggQxjBmntP7iY
 tlVDkNx97CL7LpLjzXlNXlrjWLe/6RlMMWe4mmkbb6Iwjbfb3kUpK5A46evGFe3M3ZuV
 HDlN+kruMJ6vqIqooSa2uPfCJS9i8DKjVGtKvxgbcHj6aBO4vDDVfTwDa3OjqHfE/mZZ
 B0ndg4ccUgTVJaoHBzhrfvqWcQmixvJhF0ZpCQnN9BrXAXI4Q17iGIQ8wbb+lxntfkxt
 1MiwUgHUu3OpxpvC/XITw4dL5z4/nV1U0lNn/FhzVCL489yxn242NALsT1+Z+bsv1TrD
 zmUQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHpjOeXCvaTmgnwyh5UrXakC3ifkvTL+ksZcn576tVeTqPRJkPMB2+5LkWsyV2nxSYEW+3QbAk=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFv4/gVuWpweftu5anJiXuHAhhqdbzRNlJJLR+Jk3/XDnWfCI8h
 0aMhVcOVv4QapX+MiGFTEn1XAhDkE4RFSvPqjnQ2GW+/ZBV5UUF22xD/Z7hYJWoQgQs=
X-Gm-Gg: AZFdTZc3BqJp453BgwGx3ppR7SHBGvwrCsQGaWp0R5QreGg92BSLRPshODdlTgjb5mF
 0aQ1sfW3fVcfCxXPAis+HpfnwT0XXHVgIjE4U9AdfPwHR1j5ylmUieOncw6czw5CviQKCPmtUvg
 ORt6wiXEElCRXUZlLwkEVuhZUTozm9lsViIcKLMAkK1zn2wE1S/9nlx2jlkOZsMwJYk1fliLfdI
 3zAUUM5S2ZspDv97NXwla9g8vYOfecp8zhJvTJojhAS06mqaSv+GFuECDe4/Ww8LoVMTNhpx6QP
 4iloQX2N03wGGLjt/WoTHI+meoYg8oZleIGjXit82U/59s9YAfjuVADKQasN5o+Ys/uS9uHTBQ2
 2euH+TBrtiD9JroMBV6LH6cs9P/5BA4rVmt2unaYKNxVhQ0s7zytvApBvHVswgqq51znntSrcFd
 d0YNz+Nt3u54rq00UejUpu1D9QEMTkT/mn5EUhNi4jiWaYwG/6cH9VmcSoR0y4UQ8UAXgfeaReh
 ity/AWo9gMWjA7K+5wlvZwSqX76yD2ZJhnTNN2es/PpxLywE6wSax4kciJCNXBTXerzqDdXmmm5
 SMJ0/Vb5VyNWZhW9u9RXItJWGDBarPvuTZao38CnCd7SxlU6F9kcrXF1JixKo5YlApT/dSiP55W
 cBGPVlBW6XbdWs1YQfXArRelyqn+WYVdX9L3L6n/XgyZ4PQaoEyM1fpooJZ4dwOLCcjJ6Odq+MI
 UVBkEyYB/H0yAuaC/B6zV5Qz1+HTnMrS/6CQx5KcTMpCi6XmoG0ZREHhrSGIPURj5FR3qkC2nq+
 g==
X-Received: by 2002:a05:6830:438e:b0:868:707d:f2d with SMTP id
 46e09a7af769-868707d1242mr6610886a34.10.1798663135992; 
 Wed, 30 Dec 2026 12:38:55 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8665512736dsm31382607a34.22.2026.12.30.12.38.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 12:38:55 -0800 (PST)
Date: Wed, 30 Dec 2026 14:38:53 -0600
From: Tom Rini <trini@konsulko.com>
To: Daniel Golle <daniel@makrotopia.org>
Cc: David Lechner <dlechner@baylibre.com>, Carlo Caione <ccaione@baylibre.com>,
 Jonas Karlman <jonas@kwiboo.se>, Michal Simek <michal.simek@amd.com>,
 =?iso-8859-1?Q?Rapha=EBl?= Gallais-Pou <raphael.gallais-pou@foss.st.com>,
 Peng Fan <peng.fan@nxp.com>, Padmarao Begari <padmarao.begari@amd.com>,
 u-boot@lists.u-boot-project.org
Subject: Re: [PATCH 0/4] dm: core: ofnode: release flat trees after a boot
 attempt
Message-ID: <20261230203853.GT7757@bill-the-cat>
References: <cover.1797604151.git.daniel@makrotopia.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="AawJhz3wH3SlcBzP"
Content-Disposition: inline
In-Reply-To: <cover.1797604151.git.daniel@makrotopia.org>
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--AawJhz3wH3SlcBzP
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 03:43:11PM +0000, Daniel Golle wrote:

> With OFNODE_MULTI_TREE and a flat devicetree, every tree passed to
> oftree_from_fdt() takes one of CONFIG_OFNODE_MULTI_TREE_MAX entries in
> the ofnode registry (4 by default, one of them for the control FDT) and
> keeps it until oftree_reset(), which runs once after relocation.
>=20
> Each boot attempt registers two trees: image_setup_libfdt() the
> devicetree for EVT_FT_FIXUP, and bootmeth_vbe_ft_fixup() the FIT. A
> second attempt at other addresses fills the registry. From then on the
> FIT is refused and the boot fails with "ERROR: fdt fixup event failed:
> -22", or the devicetree is refused and the fixup event is skipped
> without a message. "bootflow scan -b" walking over several FIT images is
> the easiest way to get there; sandbox shows it in its flat-tree test
> runs as "Too many registered device trees".
>=20
> Patch 1 lets oftree_dispose() release the entry of a flat tree. Entries
> are counted, since oftree_from_fdt() hands out the existing entry for a
> tree it already knows, and they keep their index, since an ofnode
> carries it. Patch 2 tests that. Patch 3 makes the two callers above
> dispose of what they register. Patch 4 turns the silently skipped fixup
> event into a boot failure.
>=20
> The buffer oftree_new() allocates for a flat tree is still not freed by
> oftree_dispose(); that is a separate change.
>=20
> Tested on sandbox with the dm, bootstd, bootm, imagemap, cedit, vbe and
> FIT tests, and with a bootstd test that boots four FIT images in a row
> in one flat-tree test run.
>=20
> Signed-off-by: Daniel Golle <daniel@makrotopia.org>
>=20
> Daniel Golle (4):
>   dm: core: ofnode: release a flat tree in oftree_dispose()
>   test: dm: ofnode: check that a disposed tree frees its entry
>   boot: release the devicetrees registered for the fixup event
>   boot: fail if the devicetree cannot be registered for fixups
>=20
>  boot/image-fdt.c      | 16 +++++++-----
>  boot/vbe_request.c    | 51 +++++++++++++++++++++++++------------
>  drivers/core/ofnode.c | 58 ++++++++++++++++++++++++++++++++++--------
>  include/dm/ofnode.h   |  4 +++
>  test/dm/ofnode.c      | 59 +++++++++++++++++++++++++++++++++++++++++++
>  5 files changed, 155 insertions(+), 33 deletions(-)

This leads to lots of CI failures such as:
https://git.u-boot-project.org/u-boot/u-boot/-/jobs/189180

--=20
Tom

--AawJhz3wH3SlcBzP
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCazVr2QAKCRAr4qD1Cr/k
Cok+AQC8BfW2tihZkNvPvTXzd38NYzaZt1OdIUwBL25fA05xQQD/Sv9ruBQe6dWM
1AdSGok2X6q6nfQLeHOE3CVLPzUvXA0=
=V4am
-----END PGP SIGNATURE-----

--AawJhz3wH3SlcBzP--
