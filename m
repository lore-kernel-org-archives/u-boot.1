Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA9FD606A31F
	for <u-boot@archiver.kernel.org>; Fri,  1 Jan 2027 14:05:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=AbwyAItf;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=xypron.glpk@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=bWXmBTaj
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3EA7D608B8;
	Fri,  1 Jan 2027 14:05:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6dbXDevRySXS; Fri,  1 Jan 2027 14:04:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 81D3560727
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798812299;
	b=sYDX16PqunHZdCjdACCfGwSNJ1e+XcsWkGugd57X/MVW+BRduDySbjs9KITu5veN2wv9
	 yHQAJyESoYHPme0rWdUOW9NTPg+Ef/AoRK3hl6baY9miRbCiq0XilJynqRnz7x0YOwcy5
	 4+fEom7sHMKlMQUlck9Udekn1V9k3eOEiMPlvN8mxtGyY4iVHkdAeUEUEywNyYcr218Iy
	 tdaUfyBBXTMR5ToA+jkAg+hdGKClB22r1nhmsyhKkTkBZFNvZ+VFdzSTijTsSV9da3AAl
	 nCDY2n78uEBJRroUKQiMreCH7s+wkE2uvXycV0WyBY1bhFBgtH14UFWUyXLFH+Oh3FA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798812299;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:DKIM-Signature:X-UI-Sender-Class:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:UI-OutboundReport:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=BdpAKIc5iwgaQQ7UIrV7qS1wNabaXH76U0mLRC9+qg8=;
	b=U8RiOKMxvmvvv1jtkKayQbU+7/0CPa6Ye7W2M1pEqAQHr5IJ+LYw/f9iAw6TgQXbqSc2
	 LJbaj6ZXHf0jal/EH9kmel0oftLo88hZKSqJTRtQ4pLQYNJGOI/uRSlay4hB4JA4so05k
	 1H3gGfVOZtV35iRHx4IkMEzzF/2jaKaDOyWuWhA0lpxOvVXOtiMd+QKYTZZxjwMvEEDeh
	 t6D5ZwKi8eV+rFkjGvbNMLNC46ZYvgGXg3GNDdRDqion4CCxxDibhHaVfGsUkxyKKw4gD
	 TgYR6j0psd93Qa6058NTGfoddV7S9NhpdKILKLnLrkiKKiErBn440hfcLiz7xoOegTA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798812299;
	bh=BdpAKIc5iwgaQQ7UIrV7qS1wNabaXH76U0mLRC9+qg8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=AbwyAItftcXAK8Xbl2YnJmMM4oE1TLdNudM1lZ/ZflcL7U+Z17Q7uINNvQ5L+v+RD
	 XFj0mPRRjmboepFwA41AE7ldoc4+bO8bUn58w9XtJjNjfsLK8bh2qcBPpDRtRXrArs
	 9+4N0bT7hs+Yd6q/SKIwkQq9OoRXfUwMp+6GAhGNFAp1oKLBsrnZBYZhoun426L5nh
	 VJleRQXSTFjMpddjxq9umsTaFZQx2nD/iRNqD3k1ZYYZksKJWki9V5P6Y1KlajFmSV
	 otob8anRpOOBNsh/B6s35bcACKJMAKMvhjVwgCz8Qxr54DoZnQTUKkPVv6D4IdtYBJ
	 5geRkW1MeDXdA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 81D3560727;
	Fri,  1 Jan 2027 14:04:59 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id C634C3D9
 for <u-boot@lists.u-boot-project.org>; Fri,  1 Jan 2027 14:04:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id B6A3D80BFF
 for <u-boot@lists.u-boot-project.org>; Fri,  1 Jan 2027 14:04:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vHM_mXZjSpE8 for <u-boot@lists.u-boot-project.org>;
 Fri,  1 Jan 2027 14:04:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 2F8BF80BFE
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=212.227.15.18
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.15.18;
 helo=mout.gmx.net; envelope-from=xypron.glpk@gmx.de; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmx.de header.i=xypron.glpk@gmx.de header.a=rsa-sha256
 header.s=s31663417 header.b=bWXmBTaj
Received: from mout.gmx.net (mout.gmx.net [212.227.15.18])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 2F8BF80BFE
 for <u-boot@lists.u-boot-project.org>; Fri,  1 Jan 2027 14:04:55 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1798812293; mf=PHh5cHJvbi5nbHBrQGdteC5kZT4=;
 rt=PHUtYm9vdEBsaXN0cy51LWJvb3QtcHJvamVjdC5vcmc+; d=gmx.de;
 s=s31663417:rsa-sha256:bf8u3YjsR3WrZhFbl06GMYf7Yl+t
 2PoUKGOv85G/oO6oTj1heQt1/DSXCQsvQ45jnctzKn+9YD/Am7xkpoKo9jroixGeK2VzYzmieNj
 JWdYkWzMBoYqTHAr9/NQSCxVSvpJJ0cLK8LE5AcJD8AYW8PY6OqJV7VWEWjKXm87BSr1PjwbQNA
 /wogEtJg7nq2ugL/i31TDWp+W1P66OYtBIsg5hzPCKR6kXDe7rUekga9pyycqkoBz6otsvLjKaq
 b+PTEB108EWCXrmBmqLwqn8g82E3qaTnd5/9RTwkDH5TsAhE3ywVymfhAfOoiMegI0bMKrIWvao
 UZ76XxuwT7KqxA==;
Message-Instance: m=1; h=sha256: s2WNpXRE+Hq+MzPcbLwW4XTQqQUJFskNNW6wcpKap4k=:
 5Nb6X8v6ew4Gd4gG5CnHVAzMsom2/aQC3CB/uWcPOr0=, sha512:
 eqQi6vZcA4uzoYXtmmrPI0msUf2el35UjcUAICw3XcfkCaF9xPmGEVUaxCRRA2p1laX0mJ5YnrMe9csqhYjjsA==:
 F01M0HJbGLhgRWcBMXoBas5sQK9nVyZLAMyoUHaE1f1j4G4JhvRirDg2D6qCn7Wtw+rFGNtAQYSh8S0CMCdm3g==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
 s=s31663417; t=1798812293; x=1799417093; i=xypron.glpk@gmx.de;
 bh=BdpAKIc5iwgaQQ7UIrV7qS1wNabaXH76U0mLRC9+qg8=;
 h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
 References:From:In-Reply-To:Content-Type:
 Content-Transfer-Encoding:cc:content-transfer-encoding:
 content-type:date:from:message-id:mime-version:reply-to:subject:
 to;
 b=bWXmBTajhYd/YrpF7mcNcBarTp03wFRMD8Uob2EULCdW3kSbw29/3EFoq3PIX+Rd
 BDFZeZX91qMLQ/x++S4XayQ8MhFMo/KCCCxt34rmabKQBLWQihSRbDA6sVRXqMJAQ
 uLcZUUQ/7VC5u+Dqu1c0DC5b1BrvvnoGlWx7CyIf2rUhvObLqDuNs24FG0YHDWByp
 Nz0he7Lywt5CNjv4Uu7CehKkgTk+gS6zx5GVzfX745Oqd2+08ziJDqferAn4AYNq3
 tfLuKP0TjwYR/ZkNKMgzgS9N1tgwWNd9C7rPdZl5ZuAN/e3UAwVBsWnZyCOoq1eQR
 UFKIEXeH1TLmPYDMkQ==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MzQg6-1yVwW527uq-0154kl; Fri, 01
 Jan 2027 15:04:53 +0100
Message-ID: <82f8f386-b0a3-426e-8a65-542b88269062@gmx.de>
Date: Fri, 1 Jan 2027 15:04:46 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] doc: uefi: iscsi: use the current name of iPXE's CPU nap
 setting
To: Davide Cunial <dcunial@proton.me>
Cc: ilias.apalodimas@linaro.org, trini@konsulko.com,
 u-boot@lists.u-boot-project.org
References: <20270101114941.699700-1-dcunial@proton.me>
Content-Language: en-US
From: Heinrich Schuchardt <xypron.glpk@gmx.de>
In-Reply-To: <20270101114941.699700-1-dcunial@proton.me>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:weTo62AiBNURF2yUUN+uCQamLkpIZQs8S1X77zvh1MuVISZeb0X
 qO6DNh467+zqDJpj10KhnL8gumtXIanRG3RNaJSqvhAEWqG72Z9CbAAFWtuwIp0S6CsBjlm
 0elaTO8SD5S5CTsC5ulYPig5FQbdHzWB7dPCGhGsFqM3+P21s23tLCs4xPaCa8pYFRpcswT
 JmUHKjuJrIsE04ZBJW4qQ==
UI-OutboundReport: notjunk:1;M01:P0:N1w1908sj9Q=;AgZnksxzs3RZqB3FacrIklSNgrW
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
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 1/1/27 12:50, Davide Cunial wrote:
> Since iPXE commit c85ad1246890 ("[efi] Centralise definition of
> efi_cpu_nap()") NAP_EFIX86 and NAP_EFIARM are one setting, NAP_EFI.
>=20
> Signed-off-by: Davide Cunial <dcunial@proton.me>

Thank you Davide for the update.

Reviewed-by: Heinrich Schuchardt <xypron.glpk@gmx.de>

> ---
>   doc/develop/uefi/iscsi.rst | 3 +--
>   1 file changed, 1 insertion(+), 2 deletions(-)
>=20
> diff --git a/doc/develop/uefi/iscsi.rst b/doc/develop/uefi/iscsi.rst
> index 104ef877..eeec7c38 100644
> --- a/doc/develop/uefi/iscsi.rst
> +++ b/doc/develop/uefi/iscsi.rst
> @@ -144,8 +144,7 @@ file src/config/local/nap.h:
>   .. code-block:: c
>  =20
>       /* nap.h */
> -    #undef NAP_EFIX86
> -    #undef NAP_EFIARM
> +    #undef NAP_EFI
>       #define NAP_NULL
>  =20
>   The supported commands in iPXE are controlled by an include, too. Putt=
ing the

