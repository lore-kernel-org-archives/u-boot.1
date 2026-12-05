Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF09B606A322
	for <u-boot@archiver.kernel.org>; Sat,  5 Dec 2026 15:54:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=I3HJlJA6;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=BvlVND/T
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8D57A80F80;
	Sat,  5 Dec 2026 15:54:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id t2cXkSE5bxgi; Sat,  5 Dec 2026 15:54:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B719B80FA2
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796486073;
	b=EfuBE/yo2zDzqZML4Yxsp7hHgmnhueo3c/RLNrM7lCn+XoIXY2Hx1MLICEo0JYj+5h8x
	 +MqnjxOOB5MYNfpZx3D1R+EgMf1G+OX4tzfe5ZkBYvzU59JzepB6yesqlULd+tAYT6ol5
	 Pp10nOkbFAvC6xguZim/D5pxy8tu0x7ZasGYKe4jmNU+ylJOmKcdCtGHraRIJmYAUKxj0
	 sK8WJ3wciIvVo+8RDJWymekKLOJFdLbINDOZfiFAugLkZpgOKpfdgmsHjuawSOqQfNQdX
	 zb4NC6dsJdxFW7yaoWEr4WwjGidFcN54JHurnrt3q1njFjUIjZSPAZzIR1vJS7K3PrQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796486073;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Clacks-Overhead:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=s+KG++20hGI+oyhYlqwCGdJRmyWp3J8GLgn3FXz+/ls=;
	b=etf0I/mr7ui3s5MigYuLovfnbJDgHO8fSiZkrn0x2yOmIs3j8bE7+uzMLmuK67HSfb1M
	 tQ3F3T8mYpWjRTenxmTh4modyjTr/zYbMnANADKmvsyA6vx8ABiX2doIDTyEZVk7nDBUD
	 9J/Lzc2kOH1+qbJh5YuDCIUZW5a3xlfWslk4j0YMwsuRaBLznfdwu6GZ3vDzYw/iuZ2bM
	 U+Jj66z6iIREbz+CZGLkYYL984U0SjY69CvWBFhQClB5iAeggFFz2gbbtkiuj/am+jNrK
	 NIqkarBBnfO7zA5iU/997lkFdwB4sIMRBFzGceWoxkjTRcCDYjgWihGVpNk3LZRApbw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796486073;
	bh=s+KG++20hGI+oyhYlqwCGdJRmyWp3J8GLgn3FXz+/ls=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=I3HJlJA6J23MTUVjW25rJMTHQNTF/gEkiPmIRp/twZB0TqufqxlV5MDkU3TK3/+E/
	 Y1O9KMtGJlqIkeh8TzD5N3/suEqc3jcq5wIxqn2yWweue0vzV859UVqhfpFAhMg1E4
	 cOAnSqe8dgQbO53IRmn3x6tj1jZgXfcv+QbOqIcFkWr67feQ424KkmgIiBnfDJGtcK
	 vBxSuB2KSd9++SuNOkjLYIMh0Xc3gCkCF7JWFfpYr5mIQlusjuIYMiXD1ToHS85RH+
	 f0JJ7A4uuyqfQNiDKjDuof9OHBv6kmNHPajMlcs88rUULW1FEdIS2/tmHx2uWgcLpd
	 nISDWgE8lunmg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B719B80FA2;
	Sat,  5 Dec 2026 15:54:33 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id EEB8436A
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 15:54:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id E0A454067C
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 15:54:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zrQtpR5OBg92 for <u-boot@lists.u-boot-project.org>;
 Sat,  5 Dec 2026 15:54:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org DFA6540665
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:32::7"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2607:f8b0:4864:32::7;
 helo=mail-oi2-x07.google.com; envelope-from=trini@konsulko.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=BvlVND/T
Received: from mail-oi2-x07.google.com (mail-oi2-x07.google.com
 [IPv6:2607:f8b0:4864:32::7])
 by smtp4.osuosl.org (Postfix) with ESMTPS id DFA6540665
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 15:54:30 +0000 (UTC)
Received: by mail-oi2-x07.google.com with SMTP id
 5614622812f47-57f0b8669c7so919345b6e.0
 for <u-boot@lists.u-boot-project.org>; Sat, 05 Dec 2026 07:54:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1796486069; x=1797090869;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=s+KG++20hGI+oyhYlqwCGdJRmyWp3J8GLgn3FXz+/ls=;
 b=BvlVND/Ts/ywi1TiMnUMe7nFG0/7tRazR77X+fFuWdfvo3dmVLfPmupa/KJP/6/FtD
 1EFH5S18j1WYO9lk1c45mJ1zxlCo3aOQEFRcnxqigriDAxhVUaylS9TVU4Lt+qF1pSh6
 yLxNTB7IGbHonpUuVaVvcGSO1sI0kxVIFRZI4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796486069; x=1797090869;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=s+KG++20hGI+oyhYlqwCGdJRmyWp3J8GLgn3FXz+/ls=;
 b=f9xjLuXCmx/jLphQDwdgRok8SVW92EN8tsiLGjPhesmIh3D2mozTIxvdxz5yc2+4cW
 Q+agQho/rIr+0z8qX1NEY6u7dqw8y74DTNcPuVHA7/h+lrmU4E5dAGWVOTau4Cmc/XOj
 j6lviK+lTVwnGapT1KjAQ1ZQZQcnwJrCCnYh3oKJEuGN7qlmS6v5Ou559RS7p0sXjwLh
 nALKOL7z5E/qyH+qXAfmN4OVlRSUQQZAPsPm7zjhQjHqmFNzlkSoNeEgac6I2reRL6YN
 XaRQavOLZtJ21dwxG4SiPIotgMZis0NEF44SiNWURq0BFw9fQr2iwTEcmtN+SrhzxHlR
 ++TQ==
X-Gm-Message-State: APuU4Z+xghEyTQuYw7LT7gXG/swanem/2SHWoj+tYxwjYmCSVqbjuu8c
 ZTLdkD+bpUMALT8djwI+ipiQEudcyt9DoL7an6085qKLnVjrxPlT+cABdP9ansPjxW8=
X-Gm-Gg: AZFdTZcgEPoXAx4p6CS8Lbfa8HBc7S4QqhIQjSDaUbQuklNdgxN/0TxboRDMFwRvpEW
 NYSaYtcJ2qYHswac3ljdoD7mNvd3pHqhtW+GtsFQKx6bEu4fU/aHQqGdKhQxYQK6jFYUCRwV3es
 fIRYspuP9G9E/kS/LgSa07SBHv6NeKMKwC3j4b8+sR3Hq355sdsi06Tuza2fiF64tbchA8+g4nB
 KdfJT5NFgJq11NmpqsOXxBPySpfO38p3JKS7m0XYwOnGia49AxjuvFKWi+aAEDVgxHmQxGaIFKE
 zq/M87XECIA16xu4AnSLONli1OzEg2sW2RytxO74ITOgNhzSmMEVKko9S/4EjxWremYXX83/VpW
 2C2oAE7GIOB/I1GdA7yHtCcQGgLcTO3zcrZ3VtDB46zGyQOA2QjCP8sN9scFipgfldGuVmLe/Sn
 1zoRT9R3VfmiauroDoFnXD3GOXg5UBKFfpjdkT+Q0gbZt7S+074uDAIox8emNFZkTXf1SjjjY3b
 DewcPbOMZ3U7R6w05FbyXfGAt3l3K3J7UoF5XkN0kyq3tb0XKEtCFgfJLlUX2qh2TRxaEluI/v5
 9H//EEjS4CoM+RhEo28Y22wN2WBwBFhQeOAiGJQt1nQfVNfpOctNS30zCL53Ocf6tbtjhdl7PQx
 thECzvaWtGlMDqa3sqxEvGwdeCkeTpM1I3DmAD7Oxb+Z+C5NxCMNq7neYqkoqpBdGg0LZaBACpf
 4CKoqkvEoAI8BdCMfzlhRARHGeUyyz+g==
X-Received: by 2002:a05:6808:320d:b0:53a:9d3c:caad with SMTP id
 5614622812f47-57f207bc00cmr5471473b6e.25.1796486069196; 
 Sat, 05 Dec 2026 07:54:29 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 5614622812f47-57f1f4336a5sm3566048b6e.1.2026.12.05.07.54.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 07:54:28 -0800 (PST)
Date: Sat, 5 Dec 2026 09:54:26 -0600
From: Tom Rini <trini@konsulko.com>
To: Andrew Goodbody <andrew.goodbody@linaro.org>
Cc: u-boot@lists.u-boot-project.org, Quentin Schulz <quentin.schulz@cherry.de>
Subject: Re: [PATCH RFC] test: Add more tools tests to CI
Message-ID: <20261205155426.GA2656162@bill-the-cat>
References: <20261123-ci_more_tests-v1-1-52e9984f42cb@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="kBZQk0CmHuYTY5zV"
Content-Disposition: inline
In-Reply-To: <20261123-ci_more_tests-v1-1-52e9984f42cb@linaro.org>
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


--kBZQk0CmHuYTY5zV
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 23, 2026 at 03:19:18PM +0000, Andrew Goodbody wrote:

> 'make check' runs various tools tests that were not being run by the CI
> scripts. Add the missing tests to the CI scripts so that CI will be a
> complete super set of the local test runs such as by 'make check'.
>=20
> Signed-off-by: Andrew Goodbody <andrew.goodbody@linaro.org>
> ---
> This patch is in response to Tom asking what is tested by 'make check'
> that is not tested by CI. This is the simple answer that shows what
> tests are not being run by CI. This does not claim to say whether these
> tests are actually useful or not.
> ---
>  .azure-pipelines.yml | 4 ++++
>  .gitlab-ci.yml       | 4 ++++
>  2 files changed, 8 insertions(+)

Unfortunately, today on next this now fails in CI:
https://git.u-boot-project.org/u-boot/u-boot/-/jobs/165564
https://git.u-boot-project.org/u-boot/u-boot/-/jobs/165565
and it looks generic enough I expect Azure to fail too.

--=20
Tom

--kBZQk0CmHuYTY5zV
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCaxQzrgAKCRAr4qD1Cr/k
Cp2tAP971H5nRw2wLLJHySrscHjBgGrlKVIXKW3rN0H2fg20DwD/eAUMGuUCu2DC
dIHTKAbUyK0WKoMd41WQz20CrQQvLQM=
=nihX
-----END PGP SIGNATURE-----

--kBZQk0CmHuYTY5zV--
