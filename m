Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2C40606A323
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 16:30:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=M5lNQTXC;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=oR2X4iBY
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 384E7821F7;
	Thu, 17 Dec 2026 16:30:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MU76a3NwTl0v; Thu, 17 Dec 2026 16:30:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 897D3821B6
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797525004;
	b=qiqDlYCF4YSE7nkYFJ58WdfJHkIW+fqIpwyFLesBm+blG+SbpJw3zW9jRQaLpTByeHHK
	 oWOeUa794xl0DpYpaba4mru4yC0ztkfetOz/FhGR0ZFW2VFR5TgAyEadQPDjEYTwc11KG
	 Gh51bBKM1qW5wfqu01lWyx6G6ChHmZm8EBDUuxq7kzrUImWQ7HhDKVWrzDBb3/Uuh5kQW
	 ImaQSLVF2JjJ6rcS/DkHlhrL59ERbQkJeOXUwMQMf5DFI5s/J2ysfln6EdX+OtuP7vE3F
	 vxi64dZcqqDh9zqAoYPHuX7gseeZX6CY+L+OfjwPCn7fXze6GtPnnm/X2/fhculhXzg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797525004;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Clacks-Overhead:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=O0A8lSpt70/Bh2Ea81y90UR61KKArTWe90+E9ezD660=;
	b=fjGdJKUITTMQm64TXvO3/h36FpjlRiroHsHxAjHcSzOuOkm2gNSujDlBw5tq3QxndgF/
	 2LtHQ4sizcCbBM56MKpv6KKskNuR3Q4fdmfkPOA8ks2ttHjmQXGFxYj8rVqFhkiwyaS+j
	 5+rtxGdWwgU/HzXZJDNu/7WKzroaY3Tnu2udEGJuTwF7Zw8lM9kq+Ez/8H0wCmUtl48hS
	 zaEYYvz+Pscq46iBgb9GvDOkM3dV0w5COKdw+oWzEbZKGXB0s6cdheFlrfD9YIIWrakxm
	 G3NQZ0whPYSEhkKwV+frvbUkcjZPfdZbB05tzwC25Ej+EZif2eBlWnmFcLqe+E4DRlw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=konsulko.com;
	dkim=pass header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=oR2X4iBY;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797525004;
	bh=O0A8lSpt70/Bh2Ea81y90UR61KKArTWe90+E9ezD660=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=M5lNQTXC3L7ogoLWQDv9CVNmBjD9o5kK+CU41cnr6h2pir5IjGafw5216sHgnDq8m
	 4t4W4DobKq+vnNEHNAd0neLFGrI8BbJWIQoKm7e4BOWc/WzbA4SrDUgZrONPXhSAcJ
	 GcJlAd/rJi6aPMuB58Dx2OgUtQaKmZTLH84gZ/tlE9+Dj03ZJ1Gb6EHXy0pIqn/auR
	 Ds0CoqQi+mNKzO4huaRdDn4etkTWoZHl0kYogqjlG3SQEkl5iCvdVUNKpSMZEGeDrN
	 WfY1kEHo8GxmQS8t+9dgzSaY6MhjTZvbJFbFos+3X5QxLv1LL778V7DvzqXeb6HRW2
	 8EioqQI2tDVVQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 897D3821B6;
	Thu, 17 Dec 2026 16:30:04 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 3DF99F3
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 16:30:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 3BBEE821B6
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 16:30:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KOMjWzKjcspy for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 16:30:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A2D4B8219B
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:31::2"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2607:f8b0:4864:31::2;
 helo=mail-oo2-x02.google.com; envelope-from=trini@konsulko.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=oR2X4iBY
Received: from mail-oo2-x02.google.com (mail-oo2-x02.google.com
 [IPv6:2607:f8b0:4864:31::2])
 by smtp1.osuosl.org (Postfix) with ESMTPS id A2D4B8219B
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 16:30:01 +0000 (UTC)
Received: by mail-oo2-x02.google.com with SMTP id
 006d021491bc7-721052c5f4cso160154eaf.0
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:30:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797525000; x=1798129800;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=O0A8lSpt70/Bh2Ea81y90UR61KKArTWe90+E9ezD660=;
 b=oR2X4iBYredrkDa/FumcWVnG/7ccemCzfIht2Vzyp/mlkcFG72tK/wRSYGwMgWegtf
 AG9nuHW30KFrHpt94M4PSfA/AnmB3F1SrN6ZBCWhOTy6Yajn2disFUUkkQSGplv4PYKo
 T5R3YGYyqFGMJFCoS30ox8pOeRwXLZ3anHZw0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797525000; x=1798129800;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=O0A8lSpt70/Bh2Ea81y90UR61KKArTWe90+E9ezD660=;
 b=ttfKFMil9EYidtgb0HZLFfSsknUjgrgf378fOK+6Ap83SMAHyT4ME53Lw1ewmnmiLq
 SMkiELvrbUsJDUgLof2s31T49Y6DXT3WqJzglRuyHF2uJmGpavkMGcfYB0aRyVbOF/Px
 uT1ZUuKjVDqFKB5huKSysv47wvi5e/SfgxXVYRlsO79UNvU21Pmk/zSYY3BB714BU+IY
 vEcN4rQKw7NaOvBazmZf7itZaMaojzRnjoEDjNTE3gKO3Kd0NdLxqwDaXQw/zY+jCykU
 oiOkh/VbUtkDFs4gBVI7V69eol0BXufvDQ0Fb7Dgc5pihKTnMNpIWq+6TK/waeWq2kTJ
 bPLw==
X-Forwarded-Encrypted: i=1;
 AL+hErEAGfoWMDB8i6FwOf5WFALPq4mLQGMquJ1MarknFcWWHTVA1oVlOqo7jeTUx9ri67NKbiI7r+8=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHc5UCAg/BM7gMCbTT6Fzd9eGcYGDAsxIxcz7i23HPBf2HNPO2A
 W0nA8fcp5cku0uhSQQXPlkqmskV6ki+787ztTMkfCB9r3PTyrsJ+GlmZKXajOBJL03o=
X-Gm-Gg: AZFdTZeM3mw0BdnzXnr9PS32tWZsGJm1qIGoigrIY12Qnmbw4RbQINyT3hEHagWQ1mR
 jtDaS36/mqx2BGU1z+9yJbHsTnjHD4AtKOoe40qMu58xpX85MoICBYTlxvkGZRQlac76KaFIolL
 PraoRoJaU3rh9VUklv3UDoTcQdToD9oTDW2WWvdQh0n5ZHXQIH/p7RznPPtYZdk6kYGL3xbmaaF
 7UpbCjgVcpoPiGIRMlBjMteEgq4ScMxXxP9srDAeAxPD0zH5YodYNZlYt0RCkCvYZhLrLX0sdKo
 K1N1lo8c5wAc9BJPYHOSemO7A32sYOmL27+9A0xOxmTAIccnGExFzlQJ5kk1OZt/lhaYToyP0S5
 LD+SZ9HRz8bPoIaTxE8I/qYrmKitnfW+9u/ZEbpKK0z7SJ21zEpJWcntHtF7nh9UUeUezS2WHJg
 UB3bHT0/Js7LUoWvYVJf3/5wRQfqtypFi6yMpdSSdjSI6pqQy9KINjrVObnOqhDtvCUNIx0lPLS
 E9PlZaX35qvnxDXjJlw26891+xkvRlxYPwNfYWJfOnonh570Jsv9Z10gTOokhKiMmf2uAt4UC5x
 PvtuttvyyTlZEJFU4MX5OJnQI4koeuZ4f1oF+GZU8PU5n4dw5NG73KanuY7rR/aIiigahXMGcsA
 9xExpZkib5qG1FoByQbCR4AeH7oKlybZ4pdYSB85MloHovfCMAK+aqjVr+L0H4FygZ4cHwH3/ro
 e0RkzK6lLY7QCPDYHsquDtrFBUpBiLfjLfeqPi/730GoRDsKuyjUW1
X-Received: by 2002:a05:6820:f035:b0:725:34f5:39ba with SMTP id
 006d021491bc7-725d4f94fd6mr1637777eaf.20.1797524999923; 
 Thu, 17 Dec 2026 08:29:59 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71e01122e7bsm7404057eaf.7.2026.12.17.08.29.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 08:29:58 -0800 (PST)
Date: Thu, 17 Dec 2026 10:29:56 -0600
From: Tom Rini <trini@konsulko.com>
To: Quentin Schulz <quentin.schulz@cherry.de>
Cc: Quentin Schulz <foss+uboot@0leil.net>, u-boot@lists.u-boot-project.org,
 Yao Zi <me@ziyao.cc>, Jiaxun Yang <jiaxun.yang@flygoat.com>
Subject: Re: [PATCH 0/4] CI: skip fewer tests
Message-ID: <20261217162940.GG3263933@bill-the-cat>
References: <20261204-ci-skip-fewer-tests-v1-0-73888fc35b8d@cherry.de>
 <69354807-3739-4abb-847b-c9c6c83dc980@cherry.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="awVXQ9FjRxLvBGhx"
Content-Disposition: inline
In-Reply-To: <69354807-3739-4abb-847b-c9c6c83dc980@cherry.de>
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


--awVXQ9FjRxLvBGhx
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 05:04:54PM +0100, Quentin Schulz wrote:
>=20
>=20
> On 12/4/26 8:12 PM, Quentin Schulz wrote:
> > Our CI skips a lot of tests, this adds some back that are easy.
> >=20
> > It's mostly due to missing packages in the container image. Of course,
> > the changes made in this series only apply once we have a new container
> > image published to DockerHub and we update .gitlab-ci.yml to make use of
> > it.
> >=20
> > There are other tests that are skipped and I have not investigated.
> >=20
> > test/py/tests/test_upl.py::test_upl_handoff is skipped, because it is
> > specific to sandbox_vpl board, but the job has an allow-list which
> > doesn't contain it. Unfortunately, adding it doesn't work, as I get:
> >   _______________________________ test_upl_handoff ____________________=
___________
> >   test/py/tests/test_upl.py:29: in test_upl_handoff
> >       ubman.restart_uboot_with_flags(flags, use_dtb=3DFalse)
> >   test/py/console_sandbox.py:80: in restart_uboot_with_flags
> >       return self.restart_uboot(expect_reset)
> >              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
> >   test/py/console_base.py:558: in restart_uboot
> >       self.ensure_spawned(expect_reset)
> >   test/py/console_base.py:522: in ensure_spawned
> >       self.wait_for_boot_prompt(loop_num =3D loop_num)
> >   test/py/console_base.py:222: in wait_for_boot_prompt
> >       raise BootFail('Bad pattern found on SPL console: ' +
> >   E   spawn.BootFail: Bad pattern found on SPL console: error_please_re=
set
> >   ----------------------------- Captured stdout call ------------------=
-----------
> >   /tpl/u-boot-tpl
> >   Failed to read RAM buffer '/tmp/sandbox_vpl/ram.bin': -1
> >   U-Boot TPL 2027.01-rc3-g53296b816e64 (Dec 04 2026 - 18:02:42 +0000)
> >   TPL: Unsupported Boot Device!
> >   Trying to boot from upl
> >   Error: -524
> >   TPL: Unsupported Boot Device!
> >   TPL: failed to boot from all boot devices
> >   ### ERROR ### Please RESET the board ###
> >   ------------ generated xml file: /tmp/test-sandbox_vpl/results.xml --=
-----------
> >=20
> > test_sqfs_load in test/py/tests/test_fs/test_squashfs/test_sqfs_load.py
> > and test_sqfs_ls in test/py/tests/test_fs/test_squashfs/test_sqfs_ls.py
> > depend on mksquashfs, which should be rather easy to mitigate by adding
> > squashfs-tools to the container image. However, the test_sqfs_ls.py is
> > extremely flaky, failing more often than not. When it does, this is what
> > I get:
> > _________________________________ test_sqfs_ls ________________________=
_________
> > test/py/tests/test_fs/test_squashfs/test_sqfs_ls.py:140: in test_sqfs_ls
> >      sqfs_run_all_ls_tests(ubman)
> > test/py/tests/test_fs/test_squashfs/test_sqfs_ls.py:100: in sqfs_run_al=
l_ls_tests
> >      sqfs_ls_at_symlink(ubman)
> > test/py/tests/test_fs/test_squashfs/test_sqfs_ls.py:70: in sqfs_ls_at_s=
ymlink
> >      assert output =3D=3D output_subdir
> > E   AssertionError: assert '** Cannot find directory. **' =3D=3D '     =
 100   ...(s), 0 dir(s)'
> > E
> > E     + ** Cannot find directory. **
> > E     -       100   subdir-file
> > E     -
> > E     -
> > E     -
> > E     - 1 file(s), 0 dir(s)
> > During handling of the above exception, another exception occurred:
> > test/py/tests/test_fs/test_squashfs/test_sqfs_ls.py:144: in test_sqfs_ls
> >      raise AssertionError
> > E   AssertionError
> > ----------------------------- Captured stdout call --------------------=
---------
> > /u-boot
> > pinctrl_select_state_full() sandbox_serial serial: pinctrl_select_state=
_full: uclass_get_device_by_phandle_id: err=3D-19
> > U-Boot 2027.01-rc3-g53296b816e64 (Dec 04 2026 - 17:53:54 +0000)
> > Reset Status: WARM Reset Status: COLD
> > Model: sandbox
> > DRAM:  256 MiB
> > Core:  319 devices, 110 uclasses, devicetree: board, universal payload =
active
> > WDT:   Not starting wdt-gpio-toggle
> > WDT:   Not starting wdt-gpio-level
> > WDT:   Not starting wdt@0
> > NAND:  4104 MiB
> > MMC:   Can't map file 'mmc1.img': Invalid argument
> >     sandbox_mmc_probe() mmc1: Unable to map file 'mmc1.img'
> > Can't map file 'mmc1.img': Invalid argument
> >     sandbox_mmc_probe() mmc1: Unable to map file 'mmc1.img'
> >             mmc_probe() mmc1 - probe failed: -1
> > mmc2: 2 (SD)Can't map file 'mmc1.img': Invalid argument
> >     sandbox_mmc_probe() mmc1: Unable to map file 'mmc1.img'
> > , mmc0: 0 (SD)
> > Loading Environment from nowhere... OK
> > In:    serial,cros-ec-keyb,usbkbd
> > Out:   serial,vidconsole
> > Err:   serial,vidconsole
> > Model: sandbox
> > Net:   eth0: eth@10002000, eth5: eth@10003000, eth3: sbe5, eth6: eth@10=
004000, eth8: phy-test-eth, eth4: dsa-test-eth, eth2: lan0, eth7: lan1
> > Hit any key to stop autoboot: 0
> > =3D> =3D>  host bind 0 /tmp/sandbox/default
> > =3D> =3D> sqfsls host 0
> >              empty-dir/
> >       1000   f1000
> >       4096   f4096
> >       5096   f5096
> >              subdir/
> >      <SYM>   sym
> > Inode not found.
> > 4 file(s), 2 dir(s)
> > =3D> =3D> sqfsls host 0 /
> >              empty-dir/
> >       1000   f1000
> >       4096   f4096
> >       5096   f5096
> >              subdir/
> >      <SYM>   sym
> > Inode not found.
> > 4 file(s), 2 dir(s)
> > =3D> =3D> sqfsls host 0
> >              empty-dir/
> >       1000   f1000
> >       4096   f4096
> >       5096   f5096
> >              subdir/
> >      <SYM>   sym
> > Inode not found.
> > 4 file(s), 2 dir(s)
> > =3D> =3D> sqfsls host 0 empty-dir
> > Empty directory.
> > =3D> =3D> sqfsls host 0 subdir
> >        100   subdir-file
> > 1 file(s), 0 dir(s)
> > =3D> =3D> sqfsls host 0 sym
> > ** Cannot find directory. **
> > =3D> =3D> sqfsls host 0 subdir
> >        100   subdir-file
> > 1 file(s), 0 dir(s)
> > =3D>
> > -------------- generated xml file: /tmp/test-sandbox/results.xml ------=
---------
> >=20
> > Then we have a bunch of tests skipped because we don't have a board with
> > the necessary Kconfig symbol enabled:
> >=20
> > =3D=3D missing non-sandbox config with CMD_AVB and CMD_MMC
> > test/py/tests/test_android/test_avb.py::test_avb_mmc_read SKIPPED
> > test/py/tests/test_android/test_avb.py::test_avb_mmc_uuid SKIPPED
> >=20
> > =3D=3D missing defconfig with CONFIG_QFW_SMBIOS
> > test/py/tests/test_smbios.py::test_cmd_smbios_qemu SKIPPED
> >=20
> > =3D=3D missing defconfig with CMD_USB_MASS_STORAGE
> > test/py/tests/test_ums.py::test_ums[NOTSET-NOTSET] SKIPPED
> >=20
>=20
> I think this is rather because we don't have a build with a board configu=
red
> with env__usb_dev_port specified. The message I get now for boards in sage
> lab is:
>=20
> SKIPPED [1] test/py/tests/test_ums.py:76: got empty parameter set for
> (env__usb_dev_port)
>=20
> > =3D=3D missing defconfig with CONFIG_CMD_ZYNQMP
> > test/py/tests/test_zynqmp_rpu.py::test_zynqmp_rpu_app_load_lockstep SKI=
PPED
> > test/py/tests/test_zynqmp_rpu.py::test_zynqmp_rpu_app_load_negative SKI=
PPED
> > test/py/tests/test_zynqmp_rpu.py::test_zynqmp_rpu_app_load_split SKIPPED
> > test/py/tests/test_zynqmp_secure.py::test_zynqmp_secure_boot_image SKIP=
PED
> > test/py/tests/test_zynqmp_secure.py::test_zynqmp_secure_boot_img_kup SK=
IPPED
> >=20
> > =3D=3D missing defconfig with CMD_LOG enabled
> > test/py/tests/test_log.py::test_log_format SKIPPED
> >=20
>=20
> This is tested by "BeagleBone Black" job. I get a pass once I run this jo=
b.
>=20
> > Then some others likely due to no board having a proper config set (this
> > is something related to the test environment for boards, haven't looked
> > into it yet, this likely involves u-boot-test-hooks or something):
> >=20
> > =3D=3D missing env__bootstage_cmd_file
> > test/py/tests/test_bootstage.py::test_bootstage_stash_and_unstash SKIPP=
ED
> >=20
>=20
> I think the RPi 4 have a config in u-boot-test-hooks with
> env__bootstage_cmd_file, but the test is still skipped because it doesn't
> enable CONFIG_BOOTSTAGE_STASH. I guess we could add that to the board and
> see where this leads us.

Ah, so here's the problem. Looking at
https://git.u-boot-project.org/u-boot/u-boot/-/jobs/181620 we are
skipping the test. That's because I put env__bootstage_cmd_file info in
to py/konsulko-labgrid/u_boot_boardenv_rpi_arm64.py but not
py/sage/u_boot_boardenv_rpi_arm64.py and these two need to get
consolidated in to one directory. I think I started on that when I also
started on moving these to being run from another machine, which also
has access to a few more boards, but also requires updating the
container with more firmware blobs.

> > =3D=3D empty env__usb_dev_port parameter (and likely missing dfu-util)
> > test/py/tests/test_dfu.py::test_dfu[NOTSET-NOTSET] SKIPPED
> >=20
>=20
> There are some boards from swarren with env__usb_dev_ports (note the
> trailing s) but I don't think they are used anyway?

A long time ago, I used to run the DFU tests, and it's harder because it
does require more coordination between DUT and ... some host. UMS is in
a similar spot. Extending the physical lab for Sage to cover this is
somewhere on my TODO list.

> > =3D=3D board "None" not... =3D> I'm suspecting we're missing a role in =
the config for qemu-x86_64
> > test/py/tests/test_distro.py::test_distro SKIPPED

Yes, this was some Simon thing.

> > =3D=3D suspecting missing env__efi_helloworld_net_http_test_skip
> > test/py/tests/test_efi_loader.py::test_efi_helloworld_net_http SKIPPED
> >=20
>=20
> I think rpi_arm64 should run this test, but somehow I don't see it in the
> list in the output (it's also not listed as skipped!!!!). c.f. https://gi=
t.u-boot-project.org/u-boot/custodians/u-boot-rockchip/-/jobs/179351

That is odd, yes.

> > test/py/tests/test_event_dump.py::test_event_dump SKIPPED
> >=20
>=20
> Only accessible on sandbox, explicitly disabled in .gitlab-ci.yml since
> commit 9420160a0d14 ("CI: Move to Ubuntu 24.04 'Noble' as the base").
>=20
> > =3D=3D missing env__fpga_under_test
> > test/py/tests/test_fpga.py::test_fpga_info_fail SKIPPED
> > test/py/tests/test_fpga.py::test_fpga_info_list SKIPPED
> > test/py/tests/test_fpga.py::test_fpga_info SKIPPED
> > test/py/tests/test_fpga.py::test_fpga_info_variable SKIPPED
> > test/py/tests/test_fpga.py::test_fpga_loadbp SKIPPED
> > test/py/tests/test_fpga.py::test_fpga_loadb SKIPPED
> > test/py/tests/test_fpga.py::test_fpga_load_fail SKIPPED
> > test/py/tests/test_fpga.py::test_fpga_loadfs_fail SKIPPED
> > test/py/tests/test_fpga.py::test_fpga_loadfs SKIPPED
> > test/py/tests/test_fpga.py::test_fpga_loadmk_fail SKIPPED
> > test/py/tests/test_fpga.py::test_fpga_loadmk_fit_external SKIPPED
> > test/py/tests/test_fpga.py::test_fpga_loadmk_fit SKIPPED
> > test/py/tests/test_fpga.py::test_fpga_loadmk_fit_variable_fpgadata SKIP=
PED
> > test/py/tests/test_fpga.py::test_fpga_loadmk_fit_variable_fpga SKIPPED
> > test/py/tests/test_fpga.py::test_fpga_loadmk_fit_variable SKIPPED
> > test/py/tests/test_fpga.py::test_fpga_loadmk_legacy_gz SKIPPED
> > test/py/tests/test_fpga.py::test_fpga_loadmk_legacy SKIPPED
> > test/py/tests/test_fpga.py::test_fpga_loadmk_legacy_variable_fpgadata S=
KIPPED
> > test/py/tests/test_fpga.py::test_fpga_loadmk_legacy_variable_fpga SKIPP=
ED
> > test/py/tests/test_fpga.py::test_fpga_loadmk_legacy_variable SKIPPED
> > test/py/tests/test_fpga.py::test_fpga_loadp SKIPPED
> > test/py/tests/test_fpga.py::test_fpga_load SKIPPED
> >=20
> > =3D=3D missing env__net_dhcp_server
> > test/py/tests/test_fpga.py::test_fpga_secure_bit_auth SKIPPED
> > test/py/tests/test_fpga.py::test_fpga_secure_bit_img_auth_kup SKIPPED
>=20
> We have a lot of boards with env__net_dhcp_server set, but I'm guessing n=
one
> of a defconfig with cmd_fpga enabled (and even if we did, I assume we wou=
ld
> need an actual fpga for those boards?).

I suspect so, yes.

> > =3D=3D missing env__gpio_dev_config
> > test/py/tests/test_gpio.py::test_gpio_clear_generic SKIPPED
> > test/py/tests/test_gpio.py::test_gpio_input_generic SKIPPED
> > test/py/tests/test_gpio.py::test_gpio_pins_generic SKIPPED
> > test/py/tests/test_gpio.py::test_gpio_pins_input_output_generic SKIPPED
> > test/py/tests/test_gpio.py::test_gpio_set_generic SKIPPED
> > test/py/tests/test_gpio.py::test_gpio_status_all_generic SKIPPED
> > test/py/tests/test_gpio.py::test_gpio_toggle_generic SKIPPED
> >=20
>=20
> No board with env__gpio_dev_config in u-boot-test-hooks. There's a global
> env__gpio_dev_config variable in test/py/tests/test_gpio.py but I'm guess=
ing
> it's not used.

Yeah. Now, if someone wants to pull up a Pi header diagram and suggest
pins that could be jumper wired for this kind of test, I could get that
done.

> > =3D=3D missing env__i2c_device_test
> > test/py/tests/test_i2c.py::test_i2c_bus SKIPPED
> > test/py/tests/test_i2c.py::test_i2c_dev SKIPPED
> > test/py/tests/test_i2c.py::test_i2c_probe_all_buses SKIPPED
> > test/py/tests/test_i2c.py::test_i2c_probe SKIPPED
> >=20
>=20
> Ditto.
>=20
> > =3D=3D missing env__i2c_eeprom_device_test
> > test/py/tests/test_i2c.py::test_i2c_eeprom SKIPPED
> >=20
>=20
> Ditto.
>=20
> > =3D=3D Setup failed for filesystem: fat12
> > test/py/tests/test_fs/test_fs_fat.py::TestFsFat::test_fs_fat1[fat12] SK=
IPPED
> > =3D=3D missing env__mdio_util_test
> > test/py/tests/test_mdio.py::test_mdio_list SKIPPED
> > test/py/tests/test_mdio.py::test_mdio_read SKIPPED
> > test/py/tests/test_mdio.py::test_mdio_write SKIPPED
> >=20
>=20
> Ditto.
>=20
> > =3D=3D missing env__memtest
> > test/py/tests/test_memtest.py::test_memtest_ddr SKIPPED
> > test/py/tests/test_memtest.py::test_memtest_negative SKIPPED
> >=20
>=20
> Ditto.
>=20
> > =3D=3D missing env__mii_device_test
> > test/py/tests/test_mii.py::test_mii_dump SKIPPED
> > test/py/tests/test_mii.py::test_mii_list SKIPPED
> > test/py/tests/test_mii.py::test_mii_read SKIPPED
> > test/py/tests/test_mii.py::test_mii_set_device SKIPPED
> >=20
>=20
> Ditto.
>=20
> > =3D=3D missing env__mmc_device_test_skip
> > test/py/tests/test_mmc.py::test_mmc_list SKIPPED
> > test/py/tests/test_mmc.py::test_mmc_dev SKIPPED
> > test/py/tests/test_mmc.py::test_mmc_ext2load SKIPPED
> > test/py/tests/test_mmc.py::test_mmc_ext2ls SKIPPED
> > test/py/tests/test_mmc.py::test_mmc_ext4load_ext4write SKIPPED
> > test/py/tests/test_mmc.py::test_mmc_ext4ls SKIPPED
> > test/py/tests/test_mmc.py::test_mmc_fatload_fatwrite SKIPPED
> > test/py/tests/test_mmc.py::test_mmc_fatls_fatinfo SKIPPED
> > test/py/tests/test_mmc.py::test_mmc_fat_read_write_files SKIPPED
> > test/py/tests/test_mmc.py::test_mmc_info SKIPPED
> > test/py/tests/test_mmc.py::test_mmcinfo SKIPPED
> > test/py/tests/test_mmc.py::test_mmc_load SKIPPED
> > test/py/tests/test_mmc.py::test_mmc_ls SKIPPED
> > test/py/tests/test_mmc.py::test_mmc_part SKIPPED
> > test/py/tests/test_mmc.py::test_mmc_rescan SKIPPED
> > test/py/tests/test_mmc.py::test_mmc_save SKIPPED
> >=20
>=20
> Ditto.
>=20
> > =3D=3D missing env__mmc_dev_config/env__mmc_rd_config/ keys (is_emmc/de=
vid)
> > test/py/tests/test_mmc_rd.py::test_mmc_dev[NOTSET] SKIPPED
> > test/py/tests/test_mmc_rd.py::test_mmc_info[NOTSET] SKIPPED
> > test/py/tests/test_mmc_rd.py::test_mmc_rd[NOTSET] SKIPPED
> > test/py/tests/test_mmc_rd.py::test_mmc_rescan[NOTSET] SKIPPED
> >=20
>=20
> Ditto (though env__mmc_dev_configs/env__mmc_rd_configs with an s).
>=20
> > =3D=3D missing env__mmc_wr_config keys (is_emmc/devid)
> > test/py/tests/test_mmc_wr.py::test_mmc_wr[NOTSET] SKIPPED
> >=20
>=20
> Ditto (though env__mmc_wr_configs with an s).
>=20
> > =3D=3D missing env__nand_device_test
> > test/py/tests/test_nand.py::test_nand_erase_all SKIPPED
> > test/py/tests/test_nand.py::test_nand_erase_block SKIPPED
> > test/py/tests/test_nand.py::test_nand_read_twice SKIPPED
> > test/py/tests/test_nand.py::test_nand_write_twice SKIPPED
> >=20
>=20
> Ditto.
>=20
> > =3D=3D missing env__pxe_boot_test_skip
> > test/py/tests/test_net_boot.py::test_net_pxe_boot_config_invalid SKIPPED
> > test/py/tests/test_net_boot.py::test_net_pxe_boot_config SKIPPED
> > test/py/tests/test_net_boot.py::test_net_pxe_boot SKIPPED
> >=20
>=20
> Covered at least by SolidRun Hummingboard 2 (lwIP).
>=20
> > =3D=3D missing env__tftp_boot_test_skip
> > test/py/tests/test_net_boot.py::test_net_tftpboot_boot SKIPPED
> >=20
>=20
> Covered at least by Pine64+.
>=20
> > =3D=3D missing env__net_dhcp6_server
> > test/py/tests/test_net.py::test_net_dhcp6 SKIPPED
> >=20
>=20
> No board with env__net_dhcp6_server set (there's a default variable
> provided, doesn't seem to be used? In any case, no tested defconfig enabl=
es
> CMD_DHCP6, so the test would be skipped anyway.
>=20
> > =3D=3D missing env__net_dhcp_server
> > test/py/tests/test_net.py::test_net_dhcp_abort SKIPPED
> >=20
>=20
> If we had env__dhcp_abort_test_skip set to False for some boards (e.g. RP=
i)
> in u-boot-test-hooks, then it'd be tested.
>=20
> > =3D=3D missing env__router_on_net
> > test/py/tests/test_net.py::test_net_network_discovery SKIPPED
> >=20
>=20
> Only sandbox defconfig has IPV6_ROUTER_DISCOVERY enabled, and we would ne=
ed
> env__router_on_net to be configrued in u-boot-test-hooks for this to work.

I've only a little bit thought about trying to get ipv6 enabled and then
tested, in the board lab.

> > =3D=3D missing env__net_static_env_vars
> > test/py/tests/test_net.py::test_net_nfs SKIPPED
> > test/py/tests/test_net.py::test_net_pxe_get SKIPPED
> > test/py/tests/test_net.py::test_net_setup_static SKIPPED
>=20
> The above are only runnable if env__net_static_env_vars and
> env__net_nfs_readable_file are configured, they are for
> py/OLI01/u_boot_boardenv_mx6qsabrelite_na.py but not sure we are testing
> that.

Yeah, I doubt we are testing that, then.

> > test/py/tests/test_net.py::test_net_tftpput SKIPPED
>=20
> In addition to the above, also needs CMD_TFTPBOOT CMD_CRC32 CMD_TFTPPUT
> enabled, which isn't done for any of the boards (except sandbox) we test =
as
> far as I could tell.

This I think is a regression then, it should be being tested on the
non-lwIP sage boards.

> > test/py/tests/test_net.py::test_net_tftpsrv SKIPPED
> >=20
>=20
> Ditto, but with CMD_TFTPSRV.

Right.

--=20
Tom

--awVXQ9FjRxLvBGhx
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCayQOBAAKCRAr4qD1Cr/k
CsXqAQC8T57pOBKE+XoQdIAtt5asWkReCJNm/A8tG/k4sYHzDQD9Hh/Nu1yANIOC
kobze7Ix6uqv1/EGsMu5ABmT8JFaJA8=
=QwDq
-----END PGP SIGNATURE-----

--awVXQ9FjRxLvBGhx--
