Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C043606A31F
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 08:07:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=P8nuanW1;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=vominov.com header.i=@vominov.com header.a=rsa-sha256 header.s=s1447476 header.b=bIRksmgZ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2821A6068A;
	Tue, 29 Dec 2026 08:07:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 91Mj9aNMHjF2; Tue, 29 Dec 2026 08:07:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 4D71560681
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798531626;
	b=K6hB8egAee1i0wr79dpqhQ0BMHSLA27AA4VMxHFZ7/vQ0n7wmdYsiLXgHq15UBOm4rAD
	 0/s4p97mZu6h7aPoKl8BbiHDdl7CcBKS/zINoop1ggUlqaKUgRbft3Ntz7AwqUX0mdhhb
	 lt0dUVn7HApzCV6uXuBdDZJQmZErovCWSQa914M87zGFHuDCc4U+S/OVEXqNnfr9xQtG6
	 xKc7jEC51HibDeU0E/t9WAp8TavTVkitbiCg+J6+7jwsHoquAUaABEc5TbloEnGkwGvlM
	 0ceYlfmrXdumEvnaOsV3HD8BmcjMt28bYzKLvk9JciaZGWMbipaecto+YGNPUBDfDug==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798531626;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 DKIM-Signature:Received:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:References:
	 In-Reply-To:X-Report-Abuse:Feedback-ID:X-smtpcorp-track:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=AOQHaORz725046uGtN1e8XGxSVX7YhjJ2inshzMn3L0=;
	b=ce1T3CEBA6PTZwzIXOJhlRzLZ8A/P65Ukx/9bQGw/xeUXe5Aw85e60fLp+yMFtw2IOD8
	 DmoAW2499ZDkNKBPfHHv1H0+/m9elK7zvdnT3on92muKeXWjb9SIKThF6UyvqA0Titogv
	 g10z3XF/m68FZY70e4UBu+RPbTtyPiUYD3jkhbxNjd0pkeHR/hQSzgy+H0Vz9NGWzAb2V
	 pPFPgZFmObBbIRv5tGBD7vlhBUAcb5mXjbZtg72Ht1xsBAHMkoG9+JmAvuoSR7fSUEkPu
	 ZICazZ/IrafEF3qxTN/NeGsJFbb6Gxpm5srRTy7WKPs5IkjyNq3jx+Qv8uZfrpHuvhQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798531626;
	bh=AOQHaORz725046uGtN1e8XGxSVX7YhjJ2inshzMn3L0=;
	h=Date:Cc:Subject:From:To:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=P8nuanW1f/zO+iMKGGBEi+ixGRJu3i4B96dCe+7r8gVYxoddIg19IIDa5Eg5J05/X
	 AjWvSY9woAgvcpXW400Ms3l9V0SnJckP4/k7e9NbuYzXRYlY3lcm3ol9AsBa7kesGH
	 VMLeWSE4MJym4zACy1AVpc4sSXOENGA1cgQj/OgmBdnzNKe14BITifZlL/msLY6Dsr
	 Ei/my6VQsw0AFVeCQeopbyprDNjrPz01USGA9DNBP01A4sBnk+1NUZhiFGfRwS1CvM
	 dt5hO9ERjMLuk30e+8ayKI51Z+Sq0etl7BjXl7UrF1duTo3tNxImZ34L/oFnJrR4ca
	 AK5nYGCm/Bmgg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4D71560681;
	Tue, 29 Dec 2026 08:07:06 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 52742D32
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 08:07:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 43EE5806FA
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 08:07:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uFQmJniAoBWl for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 08:07:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 495A48068A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=170.10.71.151
X-Greylist: delayed 266 seconds by postgrey-1.37 at util1.osuosl.org;
 Tue, 29 Dec 2026 08:07:04 UTC
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=vominov.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=vominov.com header.i=@vominov.com header.a=rsa-sha256
 header.s=s1447476 header.b=bIRksmgZ
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=170.10.71.151;
 helo=a5i151.smtp2go.com;
 envelope-from=bounce.9w7jkvsb3qlafk5=zoxupnt2pqrd=8j8ts7f0qw8vp9@em1447476.vominov.com;
 receiver=<UNKNOWN> 
Received: from a5i151.smtp2go.com (a5i151.smtp2go.com [170.10.71.151])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 495A48068A
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 08:07:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vominov.com;
 i=@vominov.com; q=dns/txt; s=s1447476; t=1798531376; h=from : subject
 : to : message-id : date : list-unsubscribe : list-unsubscribe-post;
 bh=AOQHaORz725046uGtN1e8XGxSVX7YhjJ2inshzMn3L0=;
 b=bIRksmgZeE46/q8IcMQhPqpF6x0f7PU7ZuHHctii5dwJ+tp8XXsUlUUKULnB9sR0BsBk9
 D39pubArwXzKnCoy/SrVjn2BtPE7QUFU7NHg9HyG2qCVIf9Ie+EmRjbdu9VP4Ixurbj0uOw
 cRIunGuNJ24jq1m/XCpE0UCxHWUiBWaJ5z6Rbdpjpv7ejsykH3dt4VyE4eDNl56hodExxaN
 +2LoHhoqEWo3EcbZjDSv/yiD2OloLwLBpIZQBvS76wqKWGZSc03X30cpjTZfkn5ejxmTzUJ
 0ekobM2m+arRKnGY1Y6GBrGBQHyFov1moc2bJxLVaTZlcx1cq7ODSsn/odTA==
Received: from [10.145.253.50] (helo=localhost) by smtpcorp.com with esmtpsa
 (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128:X25519)
 (Exim 4.100.3) (envelope-from <anshul@vominov.com>)
 id 1xiSA9-4o5NDgrg4vm-kFcw; Tue, 29 Dec 2026 08:02:29 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 29 Dec 2026 13:32:19 +0530
Message-Id: <DNX25F39GFHL.2L5L2Z1NBDZGJ@vominov.com>
Cc: <trini@konsulko.com>, <lukma@nabladev.com>, <mkorpershoek@kernel.org>,
 <michal.simek@amd.com>, <james.hilliard1@gmail.com>,
 <neil.armstrong@linaro.org>, <quentin.schulz@cherry.de>,
 <marek.vasut+renesas@mailbox.org>, <visitorckw@gmail.com>,
 <u-boot@lists.u-boot-project.org>, <danishanwar@ti.com>,
 <s-vadapalli@ti.com>
Subject: Re: [PATCH 1/3] common: dfu: move pci endpoint setup to common/dfu.c
From: "Anshul Dalal" <anshul@vominov.com>
To: "Aksh Garg" <a-garg7@ti.com>, "Anshul Dalal" <anshul@vominov.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261222121651.2364425-1-a-garg7@ti.com>
 <20261222121651.2364425-2-a-garg7@ti.com>
 <179844583768.837140.2130287767116394213.b4-review@b4>
 <228dedbc-47c0-4a56-b2f0-cb4a3ef7a330@ti.com>
In-Reply-To: <228dedbc-47c0-4a56-b2f0-cb4a3ef7a330@ti.com>
X-Report-Abuse: Please forward a copy of this message, including all headers,
 to <abuse-report@smtp2go.com>
Feedback-ID: 1447476m:1447476aU70_kv:1447476s1b8FrE4J0
X-smtpcorp-track: ciLf9dUGvSZa.zBRW2Cq1Dvgj.olNqbAXRq3J
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FROM_FMBLA_NEWDOM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon Dec 28, 2026 at 3:53 PM IST, Aksh Garg wrote:
> On 28/12/26 13:47, Anshul Dalal wrote:
>> On Tue, 22 Dec 2026 17:46:49 +0530, Aksh Garg <a-garg7@ti.com> wrote:
>>> diff --git a/common/Makefile b/common/Makefile
>>> index d62ea34599e..6f088b20aef 100644
>>> --- a/common/Makefile
>>> +++ b/common/Makefile
>>> @@ -56,7 +56,9 @@ obj-$(CONFIG_$(PHASE_)BLOBLIST) +=3D bloblist.o
>>>  =20
>>>   ifdef CONFIG_XPL_BUILD
>>>   ifdef CONFIG_SPL_DFU
>>> -obj-$(CONFIG_DFU_OVER_USB) +=3D dfu.o
>>> +ifneq ($(CONFIG_DFU_OVER_USB)$(CONFIG_SPL_PCI_DFU),)
>>=20
>> This might lead to size growth for SPL, has that been validated?
>
> R5 and A72 SPL image sizes increased ~32B and ~24B respectively for
> J784S4 EVM, which have CONFIG_SPL_PCI_DFU enabled in the defconfigs.
> I hope this increase is acceptable and won't create any issues.

Yeah, that should be fine. I don't see any other platforms using it yet.

>
>>=20
>>>
>>> diff --git a/common/dfu.c b/common/dfu.c
>>> index 1af8194139c..cc297da14bb 100644
>>> --- a/common/dfu.c
>>> +++ b/common/dfu.c
>>> @@ -118,3 +122,53 @@ err_detach:
>>> [ ... skip 26 lines ... ]
>>> +		pr_err("Failed to write header: %d\n", ret);
>>> +		return ret;
>>> +	}
>>> +
>>> +	bar.barno =3D BAR_0;
>>> +	bar.phys_addr =3D (phys_addr_t)CONFIG_VAL(PCI_DFU_SPL_LOAD_FIT_ADDRES=
S);
>>=20
>> Does this mean the binaries over 'dfu pci' are loaded at this hardcoded =
address?
>>=20
>
> The binaries are stored temporarily at "PCI_DFU_SPL_LOAD_FIT_ADDRESS"
> intermediate address, after which dfu_write_from_mem_addr() loads the
> binary at the backend storage device and location defined by
> "dfu_alt_info" for that alt image.
>
>> If so, it would be better to make it user configurable by an env or as a=
n
>> argument to the command itself.
>
> As PCI_DFU_SPL_LOAD_FIT_ADDRESS just acts as a temporary address, I=20
> think making this address user configurable isn't required.
>
> Please provide your insights over this.

I had misunderstood, keeping the address static is fair here. Although shou=
ld
we do an lmb_reserve here since the size is also known?

I'm not that familiar with LMB, perhaps others can chime in.

>
>>=20
>> For SPL, can we reuse SPL_LOAD_FIT_ADDRESS here?
>
> For PCI DFU at SPL stage, SPL_LOAD_FIT_ADDRESS defaults to 0x80080000
> for ARCH_K3. However, the base address of the PCIe BAR (which is used to
> transfer the binary) must be some address aligned. For K3 SoCs, the PCIe
> BAR base address must be 4MB aligned. Due to this constraint, commit
> cde77583cf0b ("spl: Add support for Device Firmware Upgrade (DFU) over
> PCIe") introduced SPL_PCI_DFU_SPL_LOAD_FIT_ADDRESS.

CONFIG_SYS_LOAD_ADDR could be used here then, it should satisfy the alignme=
nt
requirements for K3 as well.

I see that SPL_PCI_DFU_SPL_LOAD_FIT_ADDRESS was added previously but I don'=
t
see much value in having it be a separate Kconfig option, at least we shoul=
d
have it default to some other more commonly used option like above-mentione=
d
SYS_LOAD_ADDR.

>
> However, in SPL stage, SPL_PCI_DFU_SPL_LOAD_FIT_ADDRESS is the final=20
> address where the binary is loaded in RAM during PCIe boot.
> I am planning to add a few more patches to v2 to refactor the
> SPL_PCI_DFU implementation to follow the unified code approach for SPL
> and U-Boot proper stage.
>

Thanks!
