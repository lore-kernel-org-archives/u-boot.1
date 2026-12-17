Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FDC4606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 10:18:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=yBnzL78k;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=xypron.glpk@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=L/06G1K2
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id AA70D40F89;
	Thu, 17 Dec 2026 10:18:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1IhmJPzJ5tA1; Thu, 17 Dec 2026 10:18:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3969240F81
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797502680;
	b=Z7y3iyONEVipOxVjp6J8nN5/0BlBt4J+BxwjKvwRy+bnWKxEUJKtk3nKcRMy4ofTVj4M
	 Lir75MHPOVwdFcYwYLbxjMAoAZyjHHynY/gKkL0Eh0jCM8lEJduZ6wmEtj/RdDTExa0xg
	 IcrgmQgr2jvlWibeYjv/CHYvWzlbVbDrlxtcrvbIk9Z0pZc85o0uu2+QI1MrMyGY5MyWp
	 XIvKR28lR9AG6TxpizAVjZ20Afc74NuKQojG9mSaLGrtAit8qna/xN1VcTWDGGio5Lsa5
	 leOHceZmVxWZDVoCUvRynOctcBUDR6vfIXgqiYQLiuNk1OoW+Mg6wx2o03poYceEBrA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797502680;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:DKIM-Signature:X-UI-Sender-Class:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:UI-OutboundReport:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=A1UdTAjB00FC5HfQpFgmS5RkYwFxGi0072ZMvxQ9t58=;
	b=aEn7muPhINtPTNv4Wcm9BKFGOufwJ6cyY09S9nF8hKZ6f6RQsGYRnDFFKZia0gc1/tgD
	 vv8CMXtd4Z4mRaeISMX/pB5a47SM2UdHA30lXFZP6yOq1JCT/BOoZ+/bVc5REYSPCxPkc
	 fnXjX4jRRQXf4NifOgaUmSA5w5FCGRDxpvUOMDnydrxrNkDz32nbXxAuMbj2KmpORSLWi
	 NlGFJQLl6x5ca409RTuURgRQdfjRVkom9lXBBy46ycM1hanSm+Ei7XAsGGNdsUM4fEBQC
	 g8oc4FXdjeFdvcAWqvZhh2EyYetk1QFK9tQI987mzoxZ8+lpeuRtCo/O++7hvYbCxkw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797502680;
	bh=A1UdTAjB00FC5HfQpFgmS5RkYwFxGi0072ZMvxQ9t58=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=yBnzL78kYMpCqu5pZDPagfbJBgQn559B75QvOEZmYZ79zV2yGj9gBFZrw/ogVvrZ0
	 IUEKsXVLHESypStJjGskOONSP/qUF3aQZJ1AsdfODKRuTUEzOGSiuP3qMEUXXkEVRz
	 tk2C+IUxaEH8A2S0DG2W4TtWr3Lbij6azsSsBwzOqYkkbMi/McT3Bq2BBW9ukSjjL0
	 KsjHLNNFaFTy72OnW4ZWJg/CjrKnxJ3CqwCVvfRrYyHRy8FFFgVajaw1OUh3O+mWhv
	 4YM1bUhmTyvjTmwQCI6rhAi4+X3mdBna2Gtc5KgsSyamyAEDezQDuG5c9/K+Epc6wm
	 HDGjZdAzPFMcQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3969240F81;
	Thu, 17 Dec 2026 10:18:00 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 27A80111
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 10:17:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 0D497406F4
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 10:17:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pBhQGiKjUu_Y for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 10:17:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org DE8C84067E
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=212.227.17.22
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.17.22;
 helo=mout.gmx.net; envelope-from=xypron.glpk@gmx.de; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmx.de header.i=xypron.glpk@gmx.de
 header.a=rsa-sha256 header.s=s31663417 header.b=L/06G1K2
Received: from mout.gmx.net (mout.gmx.net [212.227.17.22])
 by smtp2.osuosl.org (Postfix) with ESMTPS id DE8C84067E
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 10:17:57 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1797502675; mf=PHh5cHJvbi5nbHBrQGdteC5kZT4=;
 rt=PHUtYm9vdEBsaXN0cy51LWJvb3QtcHJvamVjdC5vcmc+; d=gmx.de;
 s=s31663417:rsa-sha256:Y4XRZwqP9fbyAIIPiORdbN8q+wW1
 I45NCGblSF2EBubAnMto917PupTj9HE7J1k0LfzZPZObVi1pSQrtBip/iXe4K4RovWFmBAwvcLf
 8subvpfOxlJfJFCkj5Jl028kLZYn+l0IzR2PFTuZGH/NGbNKtxhM+ETWc2s4bTMzQaihPQVdqEy
 iehn/F8ANTmlpYVSrEcQ3XsWqA5OiUoxloT4iW+oosynXQMqoJHoDXk5LH+1XjnHU0g2kbtDqqs
 9NF1W/fnsp2fz92lTqIJRtQ0SajTYu7bmwT5UNX6y4/ShkUwu/UqujNb+RyW/9r6+yNZL+fZiY0
 u+v4s2bCDyraiw==;
Message-Instance: m=1; h=sha256: DGr8FqYiO1br2xZn9+VZ2LuYSgclnKlnSuGJiSYH2Bs=:
 +JX+CvDpJp4T1UNXWQu0vNne1Pse3+5t7I5sAl7AO+c=, sha512:
 lwguY46K/ZazEnBvbnniZGxuGDilDeClZ2wk1+7xrG4MHS/H4uhRI/bHvhcpAPsasIQx59pt3VoZ5N1TPEsH/g==:
 CnXkp+2KadaBCW/bEasHjUDSBjnTTDJvWSfgrqxjCSspjES8GxhxLTcVNxkMqrPDp/ir2+QI0yD0V7LLGjUJEQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
 s=s31663417; t=1797502674; x=1798107474; i=xypron.glpk@gmx.de;
 bh=A1UdTAjB00FC5HfQpFgmS5RkYwFxGi0072ZMvxQ9t58=;
 h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
 References:From:In-Reply-To:Content-Type:
 Content-Transfer-Encoding:cc:content-transfer-encoding:
 content-type:date:from:message-id:mime-version:reply-to:subject:
 to;
 b=L/06G1K2nB7aYjIDexokKXyrvKeaCtNWjq0mBKa3e/gy+08hBqqwVGD7useaEmZU
 PF6g6sPYhj+D/J6ASaPMEmD29Aqi1BQyF7vSO3BkniDCdZFOGrz1Xa+GmfbsHWZez
 /galwJjRHVKAZvJBgZhaEATNnGIldLtevtYuTIvbFOSg2zX1vyyoYYqcIlWzJAPX3
 yp+M2gK3kyP4hllt4wc/Bq8cAypzOKY6ILPr2SuFvInr5YTBbZd1aVlZai5WWssig
 f0HmpnmpKaxyDiqZ4MC4Eeakc7QCSFZ5SUaxbY+1mimqh5sJ2s+8trfhkBmKwfaOl
 6dDnSYh/ob7HrU4I3A==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx105
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1N63VY-1yScaQ1LB2-015AvX; Thu, 17
 Dec 2026 11:17:54 +0100
Message-ID: <f831982e-c6a0-4190-bf8b-02fdfddc4abc@gmx.de>
Date: Thu, 17 Dec 2026 11:17:53 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] efi_selftest: reproduce divide-by-zero condition in
 SetVirtualAddressMap()
To: =?UTF-8?Q?Vincent_Stehl=C3=A9?= <vincent.stehle@arm.com>
Cc: Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Tom Rini <trini@konsulko.com>, u-boot@lists.u-boot-project.org
References: <20261216-svam-v1-0-b8e61f600208@arm.com>
 <20261216-svam-v1-2-b8e61f600208@arm.com>
Content-Language: en-US
From: Heinrich Schuchardt <xypron.glpk@gmx.de>
In-Reply-To: <20261216-svam-v1-2-b8e61f600208@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:5TruYCi2zhr0rzkMPzx/EbSI+dr7x9v17Oirh9V++2Z7wZjko8+
 Y4vYOWe5c2sxGcJd9Ho0HF/a8OBOR8kq/aTf4PDTNm6IG2o6nWKCKr1VAYQd9M3mY5ERSy5
 x4FzJHFOngOPsUux5AW1s/5P1YqGgyhoWEi7rUyZTjSe51F8b4hZgBJL/D0gI6rl4vbWWt0
 gM+1U6C98WVmz2Nw5ldXQ==
UI-OutboundReport: notjunk:1;M01:P0:c6CptkaLEt4=;ldiwE0bIdoM5qj3CJQTry2Xmj9z
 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
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-14.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/16/26 14:45, Vincent Stehl=C3=A9 wrote:
> Enhance the SetVirtualAddressMap() selftest to test the case of a zero
> DescriptorSize. This, to reproduce a divide-by-zero condition.
>=20
> To make sure to catch divide-by-zero conditions on all architectures,
> the sandbox should be compiled with the following additional flags:
>=20
>    KCFLAGS=3D"-fsanitize=3Dinteger-divide-by-zero \
>             -fsanitize-undefined-trap-on-error"
>=20
> Run the test on the sandbox with the following command:
>=20
>    ./u-boot -T -c "setenv efi_selftest virtual address map; \
>                    bootefi selftest"
>=20
> Signed-off-by: Vincent Stehl=C3=A9 <vincent.stehle@arm.com>
> Cc: Heinrich Schuchardt <xypron.glpk@gmx.de>
> Cc: Ilias Apalodimas <ilias.apalodimas@linaro.org>
> Cc: Tom Rini <trini@konsulko.com>

Thank you Vincent for fixing the issue.

Reviewed-by: Heinrich Schuchardt <xypron.glpk@gmx.de>

> ---
>   lib/efi_selftest/efi_selftest_set_virtual_address_map.c | 9 +++++++++
>   1 file changed, 9 insertions(+)
>=20
> diff --git a/lib/efi_selftest/efi_selftest_set_virtual_address_map.c b/l=
ib/efi_selftest/efi_selftest_set_virtual_address_map.c
> index 8bcf89274ce..c0821c9890e 100644
> --- a/lib/efi_selftest/efi_selftest_set_virtual_address_map.c
> +++ b/lib/efi_selftest/efi_selftest_set_virtual_address_map.c
> @@ -176,6 +176,15 @@ static int execute(void)
>   {
>   	efi_status_t ret;
>  =20
> +	/* Try with a zero descriptor size. */
> +	ret =3D st_runtime->set_virtual_address_map(map_size, 0, desc_version,
> +						  memory_map);
> +	if (ret !=3D EFI_INVALID_PARAMETER) {
> +		efi_st_error("SetVirtualAddressMap returned %u\n",
> +			     (unsigned int)ret);
> +		return EFI_ST_FAILURE;
> +	}
> +
>   	ret =3D st_runtime->set_virtual_address_map(map_size, desc_size,
>   						  desc_version, memory_map);
>   	if (ret !=3D EFI_SUCCESS) {
>=20

