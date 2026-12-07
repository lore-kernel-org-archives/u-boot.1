Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60903606A33A
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 16:32:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=v6E+opsY;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=i0UcNodX
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E874B406D8;
	Mon,  7 Dec 2026 16:32:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lHL8gMKtMVy0; Mon,  7 Dec 2026 16:32:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org CFE5D406BB
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796661129;
	b=Q+36WOenl9ZFzfRQtv1Og0O2ZfZQ0a3lO8sVObXBYQTBW2ifjr9fBs+1oipga4g2uQug
	 MsSQP+Cbjy7fxbRuu7FQ8pRXPs5Lm7KUClv/dfmkXzEtrIQqTO78d++qZOJK2UA98TbtQ
	 5vjWlDmubYH+0qcNwXKC12bovJtWANvgdXHZTFQD1E9vfEj7b2x7PWkLjWIqwwL5ZFFwJ
	 mTqPAYcQU7fWrS9fUDNyXMkbwNJnO4LFoaIGAOfMMPSWl60NkxQmjTuuX77R7kLh6M+Nw
	 0/WmlCuToEaHZZ5fXNIU+vg1ChQP2RU9VYcIRADm8u1TaXQmgUgE/Ic8cdYKXD5rgpw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796661129;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Clacks-Overhead:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=IELKK548Qoq/urx4iaRiSHWVZAIq+PSvpflmEUSD918=;
	b=eNi3/bE4mcZZhhut9tyQRBHML4yiTbaiPqZ+AY4WYpE+rOhpp1oZxv43cK7GH6vLDSjZ
	 psWlpMamA2Hk2lE21AZtPBlLklM0Sn3Srh+p2eI6fhYXtCXpVbMA/GfQfS2z8QDcannG7
	 K8CaFWcIyz8IcXlwXLWD77ZGeh4J1u09Llk3vHyZsHokHeURVl7QL4rqmQthXc2p+hwHC
	 K0aTFjH6LbeUL33OLWpp5J02+T0qCnlBxLe78kV+yqhIf//gOZXnJ7kn/5fBC4Q3ybLuY
	 LDeee45fWFnpzdNVFNmeB0ySnHB9BM13+9YjNbIFekfq0bRhSp7lYS46hMVOkB8owcA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796661129;
	bh=IELKK548Qoq/urx4iaRiSHWVZAIq+PSvpflmEUSD918=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=v6E+opsYdLClzm2n+hp9ycTrzJ/Z1NLUd73X6jh7YCMWnzRutzovggLlsAk/BHcGR
	 DU90N7y7fITVmF4GwQJusDcsJjv1NIitPZtnrOrZx6AScrunFPLAxlWWBGFo7POM7l
	 CEL5Os54yrkOShUPQAkstSdxHU5ppWg9v1oR2Uw+BonZTmGGeJcrzWuwmSv0R1fvCT
	 41EBYySgDZuHoTdNcNdqksxCJEaZIR4Yx6RvggEGuDThmYCCLVX7P+5NVgzxkx/yPG
	 ApBAGY1Al+JQBibW+XVsoR9lZ7T6WCiBc/s37tfsKesrPLux0j3e/664VR8sG7Hg1w
	 Tpk8W4RiJGMQg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id CFE5D406BB;
	Mon,  7 Dec 2026 16:32:08 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 91F36372
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:32:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 771D7400B5
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:32:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YHTSb4Vkvbzg for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 16:32:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 8AB6140085
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:31::2"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2607:f8b0:4864:31::2;
 helo=mail-oo2-x02.google.com; envelope-from=trini@konsulko.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=i0UcNodX
Received: from mail-oo2-x02.google.com (mail-oo2-x02.google.com
 [IPv6:2607:f8b0:4864:31::2])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 8AB6140085
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:32:04 +0000 (UTC)
Received: by mail-oo2-x02.google.com with SMTP id
 006d021491bc7-71ad760fdddso943822eaf.1
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 08:32:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1796661124; x=1797265924;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=IELKK548Qoq/urx4iaRiSHWVZAIq+PSvpflmEUSD918=;
 b=i0UcNodXo4CENlBclJNpf2fQQ2nu7WrE2luK14Qma2ACqS70/BtHrdqfsr1JC7bQ2n
 pARA23YPLHkx5EecyAvWm/Ob87iWyhnJ3Js+H843CPSRssxkB7GIE0L4d8lH+RnZiU5s
 MXRKOOdrjiiOAJpTDksPpVZHI/g6XxK4k43Qk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796661124; x=1797265924;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=IELKK548Qoq/urx4iaRiSHWVZAIq+PSvpflmEUSD918=;
 b=PhL5t0GH8CG8NOChCY8foRjAq2Jcp9mlNM4hST9BZT9pOA/d+PH4q6vZ6fbT6PWXG9
 GQ8Bz8FRTO47Q9B4b3DdAXwzSSjAmlA48v8JYXyzemtsr3pbf+WuuQI8hz4J8OkmsVns
 gyFsVwo66Sm7F+ORybfhtlaw6uGNfNUSDee/qjH/PocreKSFFCmCmm5+lzATB7/LPx0t
 wmE5NUhhfUXXSR9zPZo5Zcky/vIUYAkW77HtTnml2bg6UUXQg6xwS0otPeD+h62RCxWZ
 IvGNs7JypITiD+p7d1sKDyP26dGmc9tvGeasRQGjzZBR+BczyH4Fao/VB+bhxLbIObef
 A3Iw==
X-Gm-Message-State: APuU4Z9ASLfSdyB9DRIpKEn7egAdR6YB35SYBRp+94CfX5qSQAsMrxIC
 PVHwsyOvFPw9N+qv2IBzobYlKd1mEfg/USOtDI0hlfcHLXP0w0E+Td3oMqx1g8Ckuag=
X-Gm-Gg: AZFdTZdsgeA5nHatu8ePT1fvpoAyDEhJh/admICqxsLzf+9sqyh6o5FqnzvKiCKhdS2
 nk/aWjgPMAfHeHQlCouoyRP4aDUxmu7NHiTwXpks2blYvZ8YdKLBWYQjX/P+DRlY4gUzUd/fa8q
 sfv/6w9khdTA6XEjhYMJoNRpEauweL5KAZPN/gQm2q+zqnNjXmIDZnxNfZN2Ubq1uKs9/yOZKi2
 AfV2n36KQonDTQ1xBGOCnZn58nQ1NMS5FChikn3KRzNcs6qMUbxYBA9GDuU6Ke65ehQpG5SFPaD
 /fxJjNiIsXpzFbzmC4h5fkz3ri7cCJ+icFyAz+aCbWfmF91bfdMkLt/11ghBM/ngEgRYrF1aMH4
 uYSZBxpGuZQu3k5yq8QqgCa3aWIWBQIjARaDSsMhrSMnhiwNyVUc0hWGXUBQC4PdFGOhYqp4MFa
 AX+uzTEGDVvLHJdCYWTTeRSLZ5xg27SxXQCA+FQaYMXSd+dQydnXRK9oJJn5AeAiQa9U2pb7475
 c1WMpQBlHSNs7A0HcmVzH2oQl3HHAia5fAj2L2o3OgsRTps7xx381QH47Nd1cHSD8DR8dmxahbs
 4vSiVENHVKOU7RcYjuCMWl/rpy0dWlsegQrGfPMuNFqhvM2rfCITBXCG9jT+mgSELE0+Ie02vpH
 KK1Em/4XKBaQCnhr20sV03wvyqnHeIwAIN+O8kqe3JBcABRlZE9+VWAuIC1910Q7P5Wyk4/ivY8
 BSKL1YOwZPOxT97K1/okSWCb3GI6cr0g==
X-Received: by 2002:a05:6820:5701:20b0:716:c772:c70f with SMTP id
 006d021491bc7-71bf21baaa2mr5609323eaf.86.1796661121008; 
 Mon, 07 Dec 2026 08:32:01 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71bef101a32sm10129956eaf.8.2026.12.07.08.32.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 08:32:00 -0800 (PST)
Date: Mon, 7 Dec 2026 10:31:58 -0600
From: Tom Rini <trini@konsulko.com>
To: Andrew Goodbody <andrew.goodbody@linaro.org>,
 Markus Niebel <Markus.Niebel@ew.tq-group.com>,
 Fabio Estevam <festevam@gmail.com>
Cc: u-boot@lists.u-boot-project.org, Quentin Schulz <quentin.schulz@cherry.de>
Subject: Re: [PATCH RFC] test: Add more tools tests to CI
Message-ID: <20261207163158.GJ3176972@bill-the-cat>
References: <20261123-ci_more_tests-v1-1-52e9984f42cb@linaro.org>
 <20261205155426.GA2656162@bill-the-cat>
 <a14cc0aa-4533-4036-a968-d6c0cf1d76e2@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="qBsjLa1ZrHiW6w9M"
Content-Disposition: inline
In-Reply-To: <a14cc0aa-4533-4036-a968-d6c0cf1d76e2@linaro.org>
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
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--qBsjLa1ZrHiW6w9M
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 07, 2026 at 02:53:21PM +0000, Andrew Goodbody wrote:
> On 05/12/2026 15:54, Tom Rini wrote:
> > On Mon, Nov 23, 2026 at 03:19:18PM +0000, Andrew Goodbody wrote:
> >=20
> > > 'make check' runs various tools tests that were not being run by the =
CI
> > > scripts. Add the missing tests to the CI scripts so that CI will be a
> > > complete super set of the local test runs such as by 'make check'.
> > >=20
> > > Signed-off-by: Andrew Goodbody <andrew.goodbody@linaro.org>
> > > ---
> > > This patch is in response to Tom asking what is tested by 'make check'
> > > that is not tested by CI. This is the simple answer that shows what
> > > tests are not being run by CI. This does not claim to say whether the=
se
> > > tests are actually useful or not.
> > > ---
> > >   .azure-pipelines.yml | 4 ++++
> > >   .gitlab-ci.yml       | 4 ++++
> > >   2 files changed, 8 insertions(+)
> >=20
> > Unfortunately, today on next this now fails in CI:
> > https://git.u-boot-project.org/u-boot/u-boot/-/jobs/165564
> > https://git.u-boot-project.org/u-boot/u-boot/-/jobs/165565
> > and it looks generic enough I expect Azure to fail too.
> Broken by
> Commit 654a4823ee79 "board: tqma6: add support for variants with i.MX6DP/=
QP
> CPU"
>=20
> It is missing a file
>=20
> $ cat configs/tqma6qp_mba6_uuu_defconfig
> #include <configs/tqma6qp_mba6_defconfig>
> #include <configs/tqma6_mba6_uuu.config>
> $ ls -al configs/tqma6qp_mba6_defconfig
> -rw-rw-r-- 1 andrew andrew 126 Dec  7 11:34 configs/tqma6qp_mba6_defconfig
> $ ls -al configs/tqma6_mba6_uuu.config
> ls: cannot access 'configs/tqma6_mba6_uuu.config': No such file or direct=
ory

Ah, OK. Adding the commit authors to fix the missing file. But, any
ideas on how to make this a fatal error intentionally, in the future?

--=20
Tom

--qBsjLa1ZrHiW6w9M
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCaxbfewAKCRAr4qD1Cr/k
CkhpAQDkes2+jGIP5NIId/CDMsbZeVtdQX04y6O+547kwL/f7QD/UFxsZZyKFlzE
5C4vZ72r/T1BwimvbdYapBQC+j1/pww=
=hxBs
-----END PGP SIGNATURE-----

--qBsjLa1ZrHiW6w9M--
