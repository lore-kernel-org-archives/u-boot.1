Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85945606A31F
	for <u-boot@archiver.kernel.org>; Thu, 31 Dec 2026 06:37:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=yJtwzRrP;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=vominov.com header.i=@vominov.com header.a=rsa-sha256 header.s=s1447476 header.b=UwxU5GsQ
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id B6161405F4;
	Thu, 31 Dec 2026 06:37:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EKaCDcG0Y0us; Thu, 31 Dec 2026 06:37:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org BE2A8405DE
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798699059;
	b=Y5qyYPOBN1G6xSEyrHIitxHGPkeZmvnuv/J2sfUn+kp3bUK8EeQA3QX93ZeM/CoEwZr9
	 7DI/k2cHUYkBv6rQSRZkkA5+UtAujoAY9wA7DBrf4o21osqCzt44XgmhREwLX4cKEnMEV
	 797NBYF0DMs327Jn9YnjjQYvW3bNbFuq9laSIRWyYyOok80cmWYHA/2HI7txo2RltI8ri
	 4hJ0d0EjhGWBLUcmmjVnEtimrhqdALsQ1DHMY9Q7+3VGJ/0m2kccSxeqRUcuphbWZGfJv
	 0v3XiwkXMxGJo5DDnd+cmM62ZXEYbwieBPJlMoziuHo7+XwDegA5y8ZQDKw19s65bgw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798699059;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:To:Cc:Subject:From:X-Mailer:References:
	 In-Reply-To:X-Report-Abuse:Feedback-ID:X-smtpcorp-track:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=mDFQ8TmzGKXrWit3duU5i6Brhzbu+v0nMHg9b817ny0=;
	b=r+IFXk71hyXEfFqo8DzcXMmqragcyqzaqw512JI+ALopYcTDGc3IvXH138O3X5pDx0hf
	 TB7mDIX67xNpu+O6d7QtZUKh1rg4c28FGjfP67RaCRoGvet5f8x75tdlvqomW8eVhTOnQ
	 iyTA4YG5YvdFwFWq9xKJkLNdEbhv2OCKVoqAOsr4xuB/0g+eYGJKc4UyTmdz3A82hEnns
	 QZ5grGc4NOU01NAxUyXpF0T5Kz5mLivyUdMFPLNWnTUiFTzu8MgibNXEBp6w+yQaD6pvo
	 UBh6+OqjiYeW3mcekIOsxJLu4ytCOG/xTi2Dtycm07JPUU1iE9SI5KUmgyvEK1Wbydw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798699059;
	bh=mDFQ8TmzGKXrWit3duU5i6Brhzbu+v0nMHg9b817ny0=;
	h=Date:To:Cc:Subject:From:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=yJtwzRrPHSAoaN2r92mDlHSyDRSL85OkPOK+3btDT+EQtvBtYZqBV8E39w03/M8AL
	 SyBRMfVptMBo8QTgWoL6bv4M92ok0j8mokSOhjI2Nbv3Kyl+c+tXUnrg+23Z/tXoHh
	 qLXTpO9SCN6bWQO6yTUn3DNTq/gOGcsnfQA3fQjzj2eHoFdeZUUqOboOY+qkHjzd7g
	 9XvfF8ZQJpbnLxc8fpy6AMNQfL4Z7wNYu2hfE+CmIxqGHNBDXgZR6c0kxJvoG2Jo8+
	 2V9XtCXIWpT+uw+5uR8Jmvk2zebEF/wBDzE93AvS700wc1bKHfRuME2mdsFzGOtrzr
	 +SxQU1OsqJy3g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id BE2A8405DE;
	Thu, 31 Dec 2026 06:37:39 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 4391533E
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 06:37:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 2965D80ABD
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 06:37:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cDVsuxb81SHY for <u-boot@lists.u-boot-project.org>;
 Thu, 31 Dec 2026 06:37:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 15AD480AAE
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=170.10.71.151
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=170.10.71.151;
 helo=a5i151.smtp2go.com;
 envelope-from=bounce.6zuiykyvs52ac61=8i9mkm3ioye2=tk2fj2cbeglsho@em1447476.vominov.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=vominov.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=vominov.com header.i=@vominov.com header.a=rsa-sha256
 header.s=s1447476 header.b=UwxU5GsQ
Received: from a5i151.smtp2go.com (a5i151.smtp2go.com [170.10.71.151])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 15AD480AAE
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 06:37:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vominov.com;
 i=@vominov.com; q=dns/txt; s=s1447476; t=1798699054; h=from : subject
 : to : message-id : date : list-unsubscribe : list-unsubscribe-post;
 bh=mDFQ8TmzGKXrWit3duU5i6Brhzbu+v0nMHg9b817ny0=;
 b=UwxU5GsQ4EL3bgGFPfNcu1saPxgqkGQ91zFr91oYQQscF61vmLdiSYxrmELXHFayXhSmM
 9IWP1rKUiC4FfRlkMnQwSKViXX3KfG70l369GqT9bIFCk0uopJ3JHgRn0ST4cluV3AYjpFD
 oSI20CC78cFlOnDJadR9oM0zsYsdRZ25ApPO7Jb80qa4uYOPG6jHVU+yi0eJqIynKU4qsjP
 eJRIFgUIFYSsAGmy0VGAFtSi6pBDHBfMPhuiz1/WJ5ZaY8HBu9eJaiRihOUX7ff05gEL12K
 2sJGDZW+2IOPmr5/JjI2BTBHxtQLfmKYKt2o87D4yg4QrnDQjr/kGsmbN7WQ==
Received: from [10.145.253.50] (helo=localhost) by smtpcorp.com with esmtpsa
 (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128:X25519)
 (Exim 4.100.3) (envelope-from <anshul@vominov.com>)
 id 1xj9mv-4o5NDgrgDg2-thxL; Thu, 31 Dec 2026 06:37:25 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 31 Dec 2026 12:07:13 +0530
Message-Id: <DNYPLCOOYU2P.2HQ6IBQ59J60J@vominov.com>
To: "Aksh Garg" <a-garg7@ti.com>, "Anshul Dalal" <anshul@vominov.com>
Cc: <trini@konsulko.com>, <lukma@nabladev.com>, <mkorpershoek@kernel.org>,
 <vigneshr@ti.com>, <m-chawdhry@ti.com>, <ccaione@baylibre.com>,
 <michal.simek@amd.com>, <Michael.Srba@seznam.cz>,
 <james.hilliard1@gmail.com>, <neil.armstrong@linaro.org>,
 <quentin.schulz@cherry.de>, <marek.vasut+renesas@mailbox.org>,
 <visitorckw@gmail.com>, <padmarao.begari@amd.com>, <daniel@makrotopia.org>,
 <u-boot@lists.u-boot-project.org>, <danishanwar@ti.com>,
 <s-vadapalli@ti.com>
Subject: Re: [PATCH v2 3/6] dfu: Unify PCI DFU implementation for SPL and
 U-Boot proper
From: "Anshul Dalal" <anshul@vominov.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261230055250.948122-1-a-garg7@ti.com>
 <20261230055250.948122-4-a-garg7@ti.com>
 <179862944133.370741.7743718680009255127.b4-review@b4>
 <0c443320-8ba5-4c3b-be7c-3d8b1eb46e0f@ti.com>
In-Reply-To: <0c443320-8ba5-4c3b-be7c-3d8b1eb46e0f@ti.com>
X-Report-Abuse: Please forward a copy of this message, including all headers,
 to <abuse-report@smtp2go.com>
Feedback-ID: 1447476m:1447476aU70_kv:1447476sZBuBq7Tx1
X-smtpcorp-track: 8B9A2JUWDv0Y.x2CVomrTipQO.cMmozwGkhsQ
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
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu Dec 31, 2026 at 11:14 AM IST, Aksh Garg wrote:
> On 30/12/26 16:47, Anshul Dalal wrote:
>> On Wed, 30 Dec 2026 11:22:47 +0530, Aksh Garg <a-garg7@ti.com> wrote:
>>> Currently, PCI DFU implementation has separate, duplicated code paths f=
or
>>> SPL and U-Boot proper, as well as phase-specific configurations scatter=
ed
>>> across common/spl/Kconfig and drivers/dfu/Kconfig.
>>>
>>> Refactor PCI DFU to follow the unified code approach for SPL and U-Boot
>>> proper stage, where a single implementation handles both stage builds.
>>> This reduces code duplication, improves maintainability, and aligns the
>>> PCI DFU code with established patterns of the USB DFU subsystem.
>>=20
>> I don't like how pci_dfu_transfer is handled between [2/6] and this patc=
h. For
>> the last patch I would suggest you add pci_dfu_transfer directly to comm=
on/dfu.c
>> instead of cmd/dfu.c. Should help reduce churn on this patch as well.
>>=20
>
> In patch 2, pci_dfu_transfer() is only being used by U-Boot proper stage=
=20
> and not by SPL stage. Adding this to common/dfu.c would have made that=20
> function an unnecessary addition for SPL stage at that point. Hence, I=20
> chose to implement it this way.

I understand the rationale but this patch then moves pci_dfu_transfer to
common/dfu.c anyways. It's okay to have one unused function for the SPL bui=
ld
from the last patch, the series would still be build bisectable and LTO sho=
uld
ensure no size growth at [2/6].

>
>>>
>>>
>>> diff --git a/common/dfu.c b/common/dfu.c
>>> index cc297da14bb..2642ec7e05a 100644
>>> --- a/common/dfu.c
>>> +++ b/common/dfu.c
>>> @@ -171,4 +179,81 @@ int pci_dfu_setup(int controller_index)
>>> [ ... skip 71 lines ... ]
>>> +			       alt_name, ret);
>>> +			return ret;
>>> +		}
>>> +
>>> +		pr_info("Write for '%s' complete\n", alt_name);
>>> +	} while (!is_spl);
>>=20
>> Why is this necessary here?
>
> During U-Boot proper stage, the "dfu pci .. " command would run a
> forever while loop, allowing the users to update as much binaries as
> they want. Once done, Ctrl+C would break this loop.
>
> During SPL phase, we do not want a forever while loop, as only one
> binary (the next bootloader binary) needs to be transferred over DFU.
>
> For DFU over USB, using -R argument in dfu-util (passed to transfer
> binaries during SPL phase) breaks the forever while loop of
> run_usb_dnl_gadget().
>

In DFU-USB, we actually stay in a forever loop if the binaries are sent wit=
hout
-R. With a Ctrl+C being the trigger to exit out of the loop and continue th=
e
boot.

Do we want the same behaviour over PCI?

If so could we implement a way to indicate a 'with reset' vs 'without reset=
'
condition to U-Boot?

Over DFU-USB I have used this feature many times when uploading multiple
binaries at the SPL stage.

>> Also you don't have to pass it as an argument, use xpl_phase instead.
>
> Thanks for suggesting this. Will use xpl_phase() =3D=3D PHASE_SPL
>
>>=20
>>>
>>> diff --git a/common/spl/Kconfig b/common/spl/Kconfig
>>> index 21648c09e92..477f6b7195d 100644
>>> --- a/common/spl/Kconfig
>>> +++ b/common/spl/Kconfig
>>> @@ -1426,53 +1426,6 @@ config SPL_PCI_DFU
>>>   	  This config enables support to download bootloaders over PCIe
>>>   	  when device is acting as an PCI endpoint.
>>>  =20
>>> -if SPL_PCI_DFU
>>=20
>> Why are SPL_PCI_* being removed?  IS_ENABLED(..) should handle both SPL =
and
>> non-SPL use cases right?
>>=20
>> IMO users should be able to choose PCI support for SPL and U-Boot proper
>> independent of the other.
>
> Users are still able to choose DFU PCI support for SPL and U-Boot proper
> independently using the configs PCI_DFU and SPL_PCI_DFU, just that the
> other required configs would become common.
>
> PCI_DFU_VENDOR_ID and PCI_DFU_DEVICE_ID are expected to be same in SPL
> and U-Boot proper stage.
>
> As after this patch, SPL_PCI_DFU_SPL_LOAD_FIT_ADDRESS just becomes an
> intermediate location to load the binaries (just like
> PCI_DFU_SPL_LOAD_FIT_ADDRESS), it won't make much sense to have these as
> different configs for different stages. Same goes for
> SPL_PCI_DFU_MAGIC_WORD.
>
> SPL_PCI_DFU_BAR_SIZE can also be made common to have same BAR size at
> SPL an U-Boot proper stages in my opinion to reduce the config options.
>

Yes, this is good. No value in duplicating these for SPL builds.

>>=20
>>> -
>>> -config SPL_PCI_DFU_SPL_LOAD_FIT_ADDRESS
>>> -	hex "Address to load FIT image when booting via DFU over PCIe"
>>> -	help
>>> -	  Specify the load address of the fit image that will be loaded
>>> -	  by SPL via DFU over PCIe.
>>=20
>> These can stay common for SPL and non-SPL builds likely using a hidden s=
ymbol
>> as guard.
>>=20

[snip]

>>>
>>> diff --git a/drivers/dfu/Kconfig b/drivers/dfu/Kconfig
>>> index b418fefc11f..0d3a09ac55e 100644
>>> --- a/drivers/dfu/Kconfig
>>> +++ b/drivers/dfu/Kconfig
>>> @@ -21,8 +21,6 @@ config PCI_DFU
>>>   	  This config enables support to download firmwares on the target
>>>   	  over PCI endpoint.
>>>  =20
>>> -if PCI_DFU
>>> -
>>=20
>> Why is this being removed here? Without any if guards, every DFU support=
ed
>> platform would have to provide the values for PCI_DFU_VENDOR_ID etc.
>>=20
>
> As the below configs have been made common between SPL_PCI_DFU and
> PCI_DFU, I thought to remove this guard to make them visible to
> SPL_PCI_DFU. I will guard this with if PCI_DFU || SPL_PCI_DFU
>

You could actually keep DFU_OVER_PCI hidden with SPL_PCI_DFU and PCI_DFU be=
ing
user facing options. Something like this:

config DFU_OVER_USB
	bool
		depends on CMD_DFU
		depends on PCI_ENDPOINT

keep SPL_PCI_DFU and PCI_DFU as they were with v1 but have them select
DFU_OVER_USB with PCI_DFU_VENDOR_ID and others being common.

config SPL_PCI_DFU
	bool "PCIe boot support"
+	select DFU_OVER_USB
	depends on SPL_PCI_ENDPOINT
	help
	  This config enables support to download bootloaders over PCIe
	  when device is acting as an PCI endpoint.

config PCI_DFU
	bool "DFU via PCI endpoint"
+	select DFU_OVER_USB
	depends on CMD_DFU
	depends on PCI_ENDPOINT
	help
	  This config enables support to download firmwares on the target
	  over PCI endpoint.

In Kconfig and common/dfu.c you can then make use of this common DFU_OVER_U=
SB
option:

	if DFU_OVER_USB

	... VENDOR_ID and other options common to SPL and U-Boot

	endif

If appropriate, keep this refactor as a saperate patch likely combined with
patch 4.

>>>
>>> diff --git a/include/dfu.h b/include/dfu.h
>>> index 4fbea95460e..3ca9454e9f9 100644
>>> --- a/include/dfu.h
>>> +++ b/include/dfu.h
>>> @@ -451,13 +451,14 @@ int dfu_write_from_mem_addr(struct dfu_entity *df=
u, void *buf, int size);
>>>  =20
>>>   #if CONFIG_IS_ENABLED(PCI_DFU)
>>>   /**
>>> - * pci_dfu_setup() - configure PCI EP controller for DFU and start the=
 link
>>> + * pci_dfu_transfer() - set up PCI EP controller and perform DFU trans=
fers
>>>    *
>>>    * @controller_index: index of the PCI EP controller to configure
>>> + * @is_spl: true if the DFU transfer is for SPL, false otherwise
>>>    *
>>>    * Return: 0 on success, negative errno on failure
>>>    */
>>> -int pci_dfu_setup(int controller_index);
>>> +int pci_dfu_transfer(int controller_index, bool is_spl);
>>=20
>> This refactor can go as a separate patch in the series alongside the cha=
nges
>> to spl_dfu_cmd.
>
> Sorry I didn't understood this part. Can you please elaborate?
>

This change and the one to spl_dfu_cmd don't alter the functionality. So it=
's
better to keep it a separate patch. Would help make this patch easier to re=
view
as well.

---
Regards,

Anshul Dalal
Vominov Systems
