Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7780606A31F
	for <u-boot@archiver.kernel.org>; Thu, 31 Dec 2026 06:02:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=MlkFA0JF;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=vominov.com header.i=@vominov.com header.a=rsa-sha256 header.s=s1447476 header.b=OmQVGL5I
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id DC52B6071B;
	Thu, 31 Dec 2026 06:02:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rNmV6BUkh2cu; Thu, 31 Dec 2026 06:02:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org DF19260707
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798696962;
	b=OvU1IhwjMPfxlqCoXBq6gR5klibI6o9z1srT78ux31k+p+IWqQUvm5zTfAOv7/lyRBYt
	 s/5q0UW8/FNxOfj4us7hR0JK9hiQcEQI7i8r2gzmLQIblQIclxxLiwn+Yhc4t0bNbrWtj
	 5Uy1ykwlvY94GhkNdgWGC5B7AzSG8YEGbHotK97zzF3W3DTBVpH9GouW/89Zg7oHaqZaw
	 FU8rtXNRZOt8WXt9yPD+ta6JkZLPOAVKY3fk5km631IhwtsaXEQrtNOwH0NhZBZV7HV+S
	 r4EdppghPe1hh5wg3KkajFbZF1jgVh+byzhk/8bV0lrJz6qqgdgLA2+ILu3jtpNoN9A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798696962;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:From:To:Cc:Subject:X-Mailer:References:
	 In-Reply-To:X-Report-Abuse:Feedback-ID:X-smtpcorp-track:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=XC/i5NgTKhK9Tysz3lH3SS6u59gig72nsCQcoWAOj8k=;
	b=cCzduE6QNH0FbbxOhPx7qxI0PB862DMxaOjsb+Ge8pI0OTvf4+dK3/7i8mIlcubleuch
	 Zlfq4raig8dCLezzcme1FXSzKflH8lri1S4zQWOK6Fm2WIdZ05vZceUArAgLZvrgnSZz0
	 oK+gRfHLGG4/4Dm+j0qL48F62ra/9tTz6QY6C6YRanacQxtK7ZNU0JALC3YL+O3so09Gl
	 ZAj/NXnAJJyW4dYLK29Grq4+9l4c51pJCqAh+XorwbHWTyHRfLoLnuWBGLmx+sVcpycx/
	 zRhrzIbLDI49qPPFMsqqK+qG7+Gvsm0yvLUUQH6O5Nn36GwioIdiPDMJmmAagSPAyOA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798696962;
	bh=XC/i5NgTKhK9Tysz3lH3SS6u59gig72nsCQcoWAOj8k=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=MlkFA0JF0XCYp+Utrac0GVEsV1rIN99dUjkkUeDSyOKzpVBK4JqhhjDZ21nS/JMSb
	 yhPasHZfSFunsjTZIJNdfp7+LZvbZ+a/Hgb9uJnwc+k99ieA1OBq51k2uWBs/EYH3/
	 o5eA88D5Lhv5F1SZ+gAZ5IzDg8bVNn92R5arnXkD1ybmIXXaM6mU7m8GCDEx1kgjxh
	 obdFSFAGCNdhNAf1ULtewhOaFtJWSK48jzqSxE9HOA++ahdgcb2xFiKRAmcxJRp8Kn
	 BJV+kbeqNpPDy+qDYuuWb0Fe+6Ez1r7EyVRky8zpqxeXaXi38XoDVjVJpeagavQyxN
	 wE5qWlpoP/mzg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id DF19260707;
	Thu, 31 Dec 2026 06:02:41 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 7C1A9D7
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 06:02:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 625AD80B80
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 06:02:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id b6NLBkMbLZSv for <u-boot@lists.u-boot-project.org>;
 Thu, 31 Dec 2026 06:02:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 59A0180B22
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=170.10.71.151
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=170.10.71.151;
 helo=a5i151.smtp2go.com;
 envelope-from=bounce.lrc123b90cla1e8=q0n26qtn6b1m=u78xi7munto8r8@em1447476.vominov.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=vominov.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=vominov.com header.i=@vominov.com header.a=rsa-sha256
 header.s=s1447476 header.b=OmQVGL5I
Received: from a5i151.smtp2go.com (a5i151.smtp2go.com [170.10.71.151])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 59A0180B22
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 06:02:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vominov.com;
 i=@vominov.com; q=dns/txt; s=s1447476; t=1798696956; h=from : subject
 : to : message-id : date : list-unsubscribe : list-unsubscribe-post;
 bh=XC/i5NgTKhK9Tysz3lH3SS6u59gig72nsCQcoWAOj8k=;
 b=OmQVGL5IAYKQMpEX05iY9FNWlqTs5B99hoTaiVOxx1rruYGd9dYPI4kEEDyogNax5wgC7
 COLToQ5g0vox9hP/7A5QwQJ31cl53tAbpUp8178V6MO0VgOtDgD1TEyvFNoH55S8yVbuHU+
 lIxsRZ2CbErPaG19iCVg41f5+vjnfG8oRXGH+z9OzjZWePM55vsJA6yWu8NPOQNVbrrsrqJ
 5iVcDvTJ6IIzEtQcDgYHUyouPs2Eyq/ZT+7URjZqS0b2OWs0I7nrtHk34KIa68AsnaDA8k+
 M0agpdY51wbexxLIbCo4fjqnCRZLQkIQV/cpB9HjfqV7LVcUuF66ov2DvT/Q==
Received: from [10.145.253.50] (helo=localhost) by smtpcorp.com with esmtpsa
 (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128:X25519)
 (Exim 4.100.3) (envelope-from <anshul@vominov.com>)
 id 1xj9F9-FnQW0hPwhE0-uyr6; Thu, 31 Dec 2026 06:02:32 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 31 Dec 2026 11:32:18 +0530
Message-Id: <DNYOUMBDFDS5.1SW8J8I9DKW1H@vominov.com>
From: "Anshul Dalal" <anshul@vominov.com>
To: "Aksh Garg" <a-garg7@ti.com>, "Anshul Dalal" <anshul@vominov.com>
Cc: <trini@konsulko.com>, <lukma@nabladev.com>, <mkorpershoek@kernel.org>,
 <vigneshr@ti.com>, <m-chawdhry@ti.com>, <ccaione@baylibre.com>,
 <michal.simek@amd.com>, <Michael.Srba@seznam.cz>,
 <james.hilliard1@gmail.com>, <neil.armstrong@linaro.org>,
 <quentin.schulz@cherry.de>, <marek.vasut+renesas@mailbox.org>,
 <visitorckw@gmail.com>, <padmarao.begari@amd.com>, <daniel@makrotopia.org>,
 <u-boot@lists.u-boot-project.org>, <danishanwar@ti.com>,
 <s-vadapalli@ti.com>
Subject: Re: [PATCH v2 1/6] common: dfu: move pci endpoint setup to
 common/dfu.c
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261230055250.948122-1-a-garg7@ti.com>
 <20261230055250.948122-2-a-garg7@ti.com>
 <179862944129.370741.7497078720762572536.b4-review@b4>
 <870bce27-1e5b-4220-86ae-fe6c01d39301@ti.com>
In-Reply-To: <870bce27-1e5b-4220-86ae-fe6c01d39301@ti.com>
X-Report-Abuse: Please forward a copy of this message, including all headers,
 to <abuse-report@smtp2go.com>
Feedback-ID: 1447476m:1447476aU70_kv:1447476spV6sCw-AC
X-smtpcorp-track: wJoTwQfdxcBC.vpckFLux4DF2.FP-WRgsklSv
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FROM_FMBLA_NEWDOM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu Dec 31, 2026 at 10:16 AM IST, Aksh Garg wrote:
>
>
> On 30/12/26 16:47, Anshul Dalal wrote:
>> On Wed, 30 Dec 2026 11:22:45 +0530, Aksh Garg <a-garg7@ti.com> wrote:
>>> diff --git a/common/dfu.c b/common/dfu.c
>>> index 1af8194139c..cc297da14bb 100644
>>> --- a/common/dfu.c
>>> +++ b/common/dfu.c
>>> @@ -118,3 +122,53 @@ err_detach:
>>> [ ... skip 45 lines ... ]
>>> +	if (ret) {
>>> +		pr_err("Failed to start ep: %d\n", ret);
>>> +		return ret;
>>> +	}
>>> +
>>> +	return 0;
>>=20
>> Nit - You could just return ret here.
>>=20
>>>
>>> diff --git a/common/spl/spl_dfu.c b/common/spl/spl_dfu.c
>>> index 7d21bb4d16a..eba88246f0f 100644
>>> --- a/common/spl/spl_dfu.c
>>> +++ b/common/spl/spl_dfu.c
>>> @@ -48,49 +46,12 @@ static int dfu_over_pcie(void)
>>> [ ... skip 19 lines ... ]
>>> -	hdr.subclass_code =3D PCI_CLASS_MEMORY_RAM & 0xff;
>>> -
>>> -	ret =3D pci_ep_write_header(dev, fn, &hdr);
>>> -	if (ret) {
>>> -		pr_err("Failed to write header: %d\n", ret);
>>> +	ret =3D pci_dfu_setup(0);
>>=20
>> Does it make sense to expose this as a Kconfig option? I see many K3 SoC=
s have
>> multiple EPs.
>
> -	uclass_get_device_by_seq(UCLASS_PCI_EP, 0, &dev);
> This itself was configured to use the first PCIe instance, which is=20
> enabled in EP mode.
>
> Yes, many K3 SoCs have multiple PCIe instances, which can be configured=
=20
> for EP mode. However, only one instance of PCIe is configured by Boot=20
> ROM (which is used for PCIe boot) for Endpoint Mode of operation. Hence,=
=20
> for PCIe boot, only that instance should be configured for EP. The same=
=20
> has been documented for PCIe boot for J784S4-EVM:=20
> https://docs.u-boot-project.org/en/latest/board/ti/j784s4_evm.html#pcie-b=
oot
>
> Independent of this, it also aligns with DFU over USB, where controller=
=20
> instance 0 is provided during SPL phase=20
> https://github.com/u-boot/u-boot/blob/next/common/spl/spl_ram.c#L143
> Hence, instance 0 is used for DFU operations at SPL stage.
>

Yeah that makes sense, thanks for the explaination.

---
Regards,

Anshul Dalal
Vominov Systems
