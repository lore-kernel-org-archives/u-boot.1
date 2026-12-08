Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C3C9606A31D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 18:03:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=crzt8kno;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=c//xw8Id
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D382140676;
	Tue,  8 Dec 2026 18:03:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0LGloezQTAuP; Tue,  8 Dec 2026 18:03:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org AB168405C6
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796752989;
	b=AgAYpgAyCQco2Vd753AR8oNkGEtdMslFUdRmKnwBNf3/AqqzV9REZEw6rSeDD6wgCg7a
	 FZsD0KA4NmTUpBN/bRi2h+noKdZwIQN8IQJDaXfdZCaMaNm+2eFRZeFsCUEM9Li+fkSUA
	 e67jNMyG3P35uoMtyKf8jucqM9M8ipc8x8BmFcyCjgR+Afcr2sDCYQa2OajrO53KUg6aX
	 ZeQlzcMUwkAKaq5VTz3EYuzewsjhmqKxDfnPkXdFG20su9AO99o/AFw8S4b+f8IMYKLLo
	 tY2tYVP/iMO3mgibpC0js67GQ0zpHPrnAiAZxfwS9umkzmLvrgMA+54t/X0HtlBNiSA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796752989;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Clacks-Overhead:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=t6B4Ma7iy8VwUpPRg8oPvaHuICltzTDgunvU73LnWLo=;
	b=YitB9yYYqod1Yf8emxHJbrf5d31GHUUkJYM7gaQRwtkkCUq0SsWkPyxJr62UM4VlJmiw
	 cpTK5HSi8RJL7qtkJUE52CEHbEuYAtWq5Sl9Ao1HLBKzDQ+ofyXsPKvFxJaLQUiMzbcu0
	 Rn0iwP/jZuuJaxaE/6PePmOkmCQXMV0w4v+4hB9CMXEMy+4GesD9Vrb0aDAHvCP10MCxA
	 84OzVO6y/IOSRS+aC8GICwg66DBAlLeDSwmdh+xsfOpPrM8wAqRNPmJ3m/86b0S8ra1wM
	 YKBTIWMFsBsLFkqTqDOvL9AlqGqEg5hdX2rZixSu8Iv4RVYS7YB6hrruWLJw4KM4SWQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796752989;
	bh=t6B4Ma7iy8VwUpPRg8oPvaHuICltzTDgunvU73LnWLo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=crzt8kno3IrYuOfUmHYC9N7fEX6xV+2zrNKSd3X66AHcQO2e6AGjWKMSXGb8k1g8q
	 VS8OMt9sqY/8/9jU8Z54V+G+iuAAu+Z/sV2o18+6SBaLPIC3lHcR4UAd6e0gDjz+PA
	 AEvUeEmr2g1350K8V68dl6Z8U7ii+oKc3ap448J6rGYyVd6dQdorjN/4yDsR5gV5Mt
	 zXlIhu5cad9F6kBZcq79898/eCoF7R0OL//OlRXXGRy9kZEwkMqTcnwa43h+hoZfZE
	 taXnQW5k6wTjjPrH5GKxj6HU7BaTPz7dNkJArylgox3rAGnlKqXsRwUL0JfOp7KAi3
	 5hwnllJJqwPBA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id AB168405C6;
	Tue,  8 Dec 2026 18:03:09 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 69EBD1BF
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 18:03:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 5B209405AE
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 18:03:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KU6uj-OyVS0X for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 18:03:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org A91244007E
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:30::9"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2607:f8b0:4864:30::9;
 helo=mail-oa2-x09.google.com; envelope-from=trini@konsulko.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=c//xw8Id
Received: from mail-oa2-x09.google.com (mail-oa2-x09.google.com
 [IPv6:2607:f8b0:4864:30::9])
 by smtp2.osuosl.org (Postfix) with ESMTPS id A91244007E
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 18:03:05 +0000 (UTC)
Received: by mail-oa2-x09.google.com with SMTP id
 586e51a60fabf-4a9971eefa8so23346fac.1
 for <u-boot@lists.u-boot-project.org>; Tue, 08 Dec 2026 10:03:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1796752983; x=1797357783;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=t6B4Ma7iy8VwUpPRg8oPvaHuICltzTDgunvU73LnWLo=;
 b=c//xw8IdOmevqo2uDAsxKkH4iN8OHyTFKCfg5OJ9fewjTlqyler7/FkolrlNcAVziX
 F6hcIz/VAxm/lTDcgMp3b8nPBd2rxzUs8VyXG8XVWbhNinwjHbAVG3gZLOHR5mDOEuzJ
 Go3yLiC9SsuNSHL3hkiF2BL/hvkKYqryKLC2U=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796752983; x=1797357783;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=t6B4Ma7iy8VwUpPRg8oPvaHuICltzTDgunvU73LnWLo=;
 b=g+5v/V3joR7rqOqIWnUH1KqEdKP+ephC8XYxt745FA3Her4pgV6bVpAVu661p4U8/d
 MkyzGJVR0b5gdza69/bhMxJtUHR3/D8UXFrMNlRVrEYdx9NN4uh8mdnuSvhABA5zHzzp
 ixEL4g6voom7JxOfwklm+rjq1jdEHQpcLUxQc2SPE++yEDx15Y6Z+bN5PtNvk3LnoSUb
 +2a16H39+IGAhgiV5zYe22MggYxz0lR8CZ8JZELdj2yR7hx7ESYO2kl98ruOa4GA5sit
 Qc11iOyOdzZIYA9OWynZgRfejcriRF53O9DLZh7j7qIX2bkGG2LMSsNr64JP8bAxJxLd
 /pXg==
X-Forwarded-Encrypted: i=1;
 AL+hErHOoHdXcEPUV/WiMYJ/lBEk506g81dxpa+X3VBVwZv+nIsKpkkbY0tlFgiQ8kju1LYHPlmWHto=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHQ6hACdV0u0QWSYX+y6QStVTzeWWGMKujoqwWm6J3lVpIdrb4E
 D7jXCNR1SZrA+RIV89OUJQgH/W8/ZMzj6TI/dhixhu7vdL3b1U+2T4XIdWpKuyan+h8=
X-Gm-Gg: AZFdTZegg+5Y7UFgCpu1lFAghhdzjEYlQCw43fcUfMBjsuynsX2vGhDH464qBejYabp
 JtIX+9hGRA9NRr73+GPNOVF3eHcBccLJroBih8UEmjqG+K8PcSMWWPlFh/JYdOvICY07z7S5MQi
 4Qm6jz0BygXT8mFlJ5UHctjrT2nnDvIccnvLOwoZocnzuuLZIg8BpzInRSDbTFZ8KV74Abdr3IN
 ZSTnpipWMN8fz1puZMMC3JFHAZLhJ7ThDBRJ295cckb7J37JesCsUqu17T2V/Mc70W5iQTiZ8T1
 ZpYO1tEL4QsnZKfIP+TCgVsJ+eGfWia/D1s9vCfysrbenB9CkJcyv4kykmVX8f2us+buxMjFkz/
 BWe35Qg6XpxVd1a+5b4+5O9Ydk54qjgir3yK0r2S46QW6UrhOWR/kKy7UY4G3Fr1EIEQUgG/KJR
 CaqyTd6Gd7Iqzy3b/hxs/tSjgnCArczm0MqQ2KRi1iVX/wEHiML1ChYHhZdoJGIhI9ZJpzjPcvg
 CedswP0hDDdgwUcUqnJoSbdV1p9j5PGNtXE9JDiyx8RsE0StL2sWPfvPS5+vzQGWPfvgHWbY8fS
 5+/it4VKBsgDPJKEQG938EGPe/yy8nZNpuYRpHDYr8VWGoZSj48mS8w4kqiv2yptBnduqmLJLLK
 rtgEXxOhznXx3Du/tP/0/KmoAXd/KKOwPZkDiBh5PRuXQ6YvtQDVlSTRQgyJdekASP1542G3J+u
 TRUTpzPpnBZhF7xYlClp9+G3IzlAJAZA==
X-Received: by 2002:a05:6870:b90:b0:4a7:4c93:75a1 with SMTP id
 586e51a60fabf-4e3d85a3801mr11405006fac.62.1796752982938; 
 Tue, 08 Dec 2026 10:03:02 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4f4c0647f2bsm170291fac.8.2026.12.08.10.03.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 10:03:02 -0800 (PST)
Date: Tue, 8 Dec 2026 12:03:00 -0600
From: Tom Rini <trini@konsulko.com>
To: Andrew Goodbody <andrew.goodbody@linaro.org>
Cc: Markus Niebel <Markus.Niebel@ew.tq-group.com>,
 Fabio Estevam <festevam@gmail.com>, u-boot@lists.u-boot-project.org,
 Quentin Schulz <quentin.schulz@cherry.de>
Subject: Re: [PATCH RFC] test: Add more tools tests to CI
Message-ID: <20261208180300.GS3176972@bill-the-cat>
References: <20261123-ci_more_tests-v1-1-52e9984f42cb@linaro.org>
 <20261205155426.GA2656162@bill-the-cat>
 <a14cc0aa-4533-4036-a968-d6c0cf1d76e2@linaro.org>
 <20261207163158.GJ3176972@bill-the-cat>
 <1b1d0d37-1d96-4564-990a-6cd619c7550c@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="pc/TteJiG9WBg3sR"
Content-Disposition: inline
In-Reply-To: <1b1d0d37-1d96-4564-990a-6cd619c7550c@linaro.org>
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
X-Spam-Status: No, score=-21.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--pc/TteJiG9WBg3sR
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 08, 2026 at 03:01:51PM +0000, Andrew Goodbody wrote:
> On 07/12/2026 16:31, Tom Rini wrote:
> > On Mon, Dec 07, 2026 at 02:53:21PM +0000, Andrew Goodbody wrote:
> > > On 05/12/2026 15:54, Tom Rini wrote:
> > > > On Mon, Nov 23, 2026 at 03:19:18PM +0000, Andrew Goodbody wrote:
> > > >=20
> > > > > 'make check' runs various tools tests that were not being run by =
the CI
> > > > > scripts. Add the missing tests to the CI scripts so that CI will =
be a
> > > > > complete super set of the local test runs such as by 'make check'.
> > > > >=20
> > > > > Signed-off-by: Andrew Goodbody <andrew.goodbody@linaro.org>
> > > > > ---
> > > > > This patch is in response to Tom asking what is tested by 'make c=
heck'
> > > > > that is not tested by CI. This is the simple answer that shows wh=
at
> > > > > tests are not being run by CI. This does not claim to say whether=
 these
> > > > > tests are actually useful or not.
> > > > > ---
> > > > >    .azure-pipelines.yml | 4 ++++
> > > > >    .gitlab-ci.yml       | 4 ++++
> > > > >    2 files changed, 8 insertions(+)
> > > >=20
> > > > Unfortunately, today on next this now fails in CI:
> > > > https://git.u-boot-project.org/u-boot/u-boot/-/jobs/165564
> > > > https://git.u-boot-project.org/u-boot/u-boot/-/jobs/165565
> > > > and it looks generic enough I expect Azure to fail too.
> > > Broken by
> > > Commit 654a4823ee79 "board: tqma6: add support for variants with i.MX=
6DP/QP
> > > CPU"
> > >=20
> > > It is missing a file
> > >=20
> > > $ cat configs/tqma6qp_mba6_uuu_defconfig
> > > #include <configs/tqma6qp_mba6_defconfig>
> > > #include <configs/tqma6_mba6_uuu.config>
> > > $ ls -al configs/tqma6qp_mba6_defconfig
> > > -rw-rw-r-- 1 andrew andrew 126 Dec  7 11:34 configs/tqma6qp_mba6_defc=
onfig
> > > $ ls -al configs/tqma6_mba6_uuu.config
> > > ls: cannot access 'configs/tqma6_mba6_uuu.config': No such file or di=
rectory
> >=20
> > Ah, OK. Adding the commit authors to fix the missing file. But, any
> > ideas on how to make this a fatal error intentionally, in the future?
> Digging into this a bit more. The broken commit missing a file is the cau=
se
> of the CI failure coupled with some strange behaviour from buildman.
> buildman attempts to build its list of boards and seems to abort early in
> the failing case, presumably as a result of the broken defconfig. However=
 I
> do not understand why this did not show up earlier nor why I cannot
> reproduce it locally, I can only make it happen in CI.
> As for making it fatal, the buildman line in question has a 'set -e' plac=
ed
> after it which seems deliberate from the commit that put it there, but th=
ere
> is not an explanation why.
>=20
> Commit b6d4e0850bc3 "CI: Move to Ubuntu 2022.04 "Jammy" for CI base"
>=20
> Locally buildman complains about the broken defconfig but continues to run
> and finish the 'tools-only' build. In CI buildman exits with "No matching
> boards found" and its board.cfg file is half the size it should be and do=
es
> not contain the tools-only entry. This failure to build tools-only then
> results in not finding the 'QUIET_NOTFOUND' symbol.
>=20
> It would be good if either buildman definitively had a way to detect and
> report a broken defconfig and that it would be caught by the scripts or e=
lse
> would definitively not fail to build the requested board when an unrelated
> board's defconfig is broken. Preferably both.

Thinking back to that commit, I'm unsure if it might have been a
pipefail type problem I didn't notice correctly, or some defaults with
how buildman sees errors / warnings vs what I wanted it to do. I do also
wonder if we could just drop the 'set -e' now, or at least do that and
debug what's really going on.

--=20
Tom

--pc/TteJiG9WBg3sR
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCaxhGUAAKCRAr4qD1Cr/k
Cg8SAQDA2w4ohcSrbYeZQchEczZy22bTlmQI31QDa+iSQmq0IgD9GccDWWMHni1B
xg8ZQ7MaONbGPZVa0XV76qapl1InMg0=
=N7Gq
-----END PGP SIGNATURE-----

--pc/TteJiG9WBg3sR--
