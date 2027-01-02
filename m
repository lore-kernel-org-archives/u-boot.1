Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB625606A31F
	for <u-boot@archiver.kernel.org>; Sat,  2 Jan 2027 09:19:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=mJgvVbpG;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=xypron.glpk@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=GYx4VLTS
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id AE3AA80A92;
	Sat,  2 Jan 2027 09:19:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id usSPqIJ3DIym; Sat,  2 Jan 2027 09:19:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org D077C80A70
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798881552;
	b=ROwfNephBVj254gEFIS5Re0KjDQuYPZCAA5UDsNrlK0gSf/+jKVHFre8hHogL07t0xGt
	 ETQWuyf5gUP8pfZ+SFUnE+35Eqizy+WBvPG8iE0ZH57etcSfKPoDVVxnKEuKqo5Jl0F1l
	 ZLw1mcbhCn9jG8ZvjZmhQsMVNj5mVHQlvLpbXcJSrjtq9bXcztC3cn0fOomNSjX4hd3Ct
	 0SEC5i/0fHVJWSo/R3iV2llGo2zeld/4EaJz/V2dUGgsMORWlfcRHJHsgN5ztUWMw2dCA
	 BaALBih7QXw3ALbpg7HhZLQxauL9SqmVk2q256NcEikohtxNFBDCB1F+Lc1nxrnlvNA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798881552;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:DKIM-Signature:X-UI-Sender-Class:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:UI-OutboundReport:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=kAMlTtKABWomAc6xa+WFSklprTav8DmpOofMGDJtm48=;
	b=PdNBl6JJM0KJYAEbQ3Sb11mtE2VP1/YPftlbFw3PIm5QlZTXhLxhbQ55olQaRn1rujJ1
	 pNYcrdRQHqsXXvRUYy+hkocvzFwlq+0fFRG4JHGSG9Oi8D2oBhBFxYXb6GBC/KKfXStO+
	 1d74VmE2BbiNPPzACKmDtr4zl2W+wz++I944NIrprRQdC2uHlSdmk0WVrFr/TzhmuDI1P
	 PcNqhVDAwpqs1krPRNCGpa2bSge8veNrxF3GV3+J5YklBF3zEJBS7E92yow0YECpJNvDX
	 csRtnuPBCCDKOQduKMkd+Y0wjvPtEB9GSCcK+QjlzGJ3/iWAKC3H7RrYINptPlCeWaw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798881551;
	bh=kAMlTtKABWomAc6xa+WFSklprTav8DmpOofMGDJtm48=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=mJgvVbpGnh+1ahjsE3NwfhMA45Kmzp83t6l0w0uQUT0/RTWCb4Xk9J6xvjWwM3ibT
	 oJ3qt+MYe+1NHFiScKjUFb2y0Ts+7ihBbpQW+usDbh1JkCHLVmv9/R7bX3u1Z1Z4xd
	 rGMiVAVKvC1pDrSFsSL8CzRgRIg3w9n8uLadecYJ/Cgw7KXJy/14nyb+MxgJuh8+nk
	 548pg2U1G1MXP2pr/Uzri9FipdnELUmV/EIZjyCirOgic/p6Mo07VUYh2sWTd49nxH
	 2ChQs+I1mlzcPOgqemIdSY/PWubCFOps3fLyRcPYSgCk8FJIaV3MRXsvBbfpDUbCls
	 8zzc7rzeM6Rqg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D077C80A70;
	Sat,  2 Jan 2027 09:19:11 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 84CCDD7
 for <u-boot@lists.u-boot-project.org>; Sat,  2 Jan 2027 09:19:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 758F5405D0
 for <u-boot@lists.u-boot-project.org>; Sat,  2 Jan 2027 09:19:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IeLfY68SwmM0 for <u-boot@lists.u-boot-project.org>;
 Sat,  2 Jan 2027 09:19:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 6A22B405AB
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=212.227.17.22
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.17.22;
 helo=mout.gmx.net; envelope-from=xypron.glpk@gmx.de; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmx.de header.i=xypron.glpk@gmx.de header.a=rsa-sha256
 header.s=s31663417 header.b=GYx4VLTS
Received: from mout.gmx.net (mout.gmx.net [212.227.17.22])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 6A22B405AB
 for <u-boot@lists.u-boot-project.org>; Sat,  2 Jan 2027 09:19:07 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1798881545; mf=PHh5cHJvbi5nbHBrQGdteC5kZT4=;
 rt=PHUtYm9vdEBsaXN0cy51LWJvb3QtcHJvamVjdC5vcmc+; d=gmx.de;
 s=s31663417:rsa-sha256:MR7mgYMx25yeEiLkso/ohuWwQuTC
 0E2lw2aETNJT8nUIATMUZBhPpZrE6aDRD2I4Fm0u3gO8GoJoPFV90cGj/D/oaeAi5OOGdM8ONCU
 PIVt3tOT+QkZal0dqR4f2s21A31uGPAg7rCft/FiH2FVjiw2Kk1Jfy09ua+3fDF/yXFJhoMMVMf
 9Yeazmd6Q0Lzdce6oc/jyW4bqZTCc+juRw1JyTUujNVYuyo+Hwhs9ExQD98FhiwrQM3idPCtpxx
 9zfsTV3awJHvK7WTBS2oZyRxN68EEczyafaXd97Buxa0F71uSDz+sCyUKBKoIt+7hANn5Ae4RVW
 sZxAfU1iJcUbjg==;
Message-Instance: m=1; h=sha256: 2HPwXUgvW3S8DZ+r7Kf9Lr5i1d6BiwH1DYMYYu33cJY=:
 I7pySXXf1RsOPNK+r6+9G5n8klf0LalQWmIWjVQeY5U=, sha512:
 eSOiBErwgnZ5nDyRz3cfYuJGsoByeFnE2eRimwQyUuJwqpcADggkOR9/xhar0ysZVoW9CnjmU0d8te09i5yLpg==:
 RUTFIfgXm1aB/YdkgELb9/JXatcjhrZiPj/WGo+n0hMAUO4lQXXWZ7bwqvcG5i3g88j+6aN3wCTgi2vuuWPsdw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
 s=s31663417; t=1798881531; x=1799486331; i=xypron.glpk@gmx.de;
 bh=kAMlTtKABWomAc6xa+WFSklprTav8DmpOofMGDJtm48=;
 h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
 References:From:In-Reply-To:Content-Type:
 Content-Transfer-Encoding:cc:content-transfer-encoding:
 content-type:date:from:message-id:mime-version:reply-to:subject:
 to;
 b=GYx4VLTSz4kgKTM0XKF0ABjBqfQ5GoTKQ5ePH+BmKh/ujxI7cct0crVIrgeVtAZ3
 6qoeoKAMkijN4l9NYLOry8WSjmW0+5xwGGDXiF4VdyP2+0l9o+3AcOLqK+uLmy0ml
 XSudRtJ5CtI7ZbW90QJDcRav0+TokA+7UI2nq+TyottX3QLibNvfChbYbpmL6n3ZV
 RrzK5vskv1kmpp/VXIHLtZ4udDw3dsz92pgol7poe4Y8ctkoGzATc2TOIhf9zN0es
 jTb4YllmxZKKWm1bsnYhnkUptjMiFwQUnERFw2GAZv1CoOuT0kiwvLZvayJ/xYqH/
 UvFdQANro15j2JDUNA==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MKKYx-1y1C3p3tlf-00Sisw; Sat, 02
 Jan 2027 10:18:51 +0100
Message-ID: <9c92ac70-7cb2-4bdc-840c-e4ab3bf666f4@gmx.de>
Date: Sat, 2 Jan 2027 10:18:48 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] efidebug: capsule: add a command to list updatable
 firmware images
To: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Cc: Tom Rini <trini@konsulko.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Quentin Schulz <quentin.schulz@cherry.de>, Heiko Stuebner <heiko@sntech.de>,
 Marek Vasut <marek.vasut+renesas@mailbox.org>,
 Aristo Chen <aristo.chen@canonical.com>, u-boot@lists.u-boot-project.org
References: <20261114-efidebug-capsule-images-v2-1-f66f0513d3d2@oss.qualcomm.com>
Content-Language: en-US
From: Heinrich Schuchardt <xypron.glpk@gmx.de>
In-Reply-To: <20261114-efidebug-capsule-images-v2-1-f66f0513d3d2@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:ApoWgrzuYcp+cqOfa0R3hmYWskKlYUoEog/f9DQHNlcReYNyiMc
 gBhFYf5DzapPT5OryjKLZpaSWBWUNIehT0rQzdPQ9Z4+ZNH8VmFKhpf4Ft92SbNhYsc8H4z
 EZ61K6pq2DozhG0RY2d7JpFaYXlzhk3hz1A5t3Q8x0F0CfaRtXCk5llJqe6AGg3mYVD1uaY
 dO33dgim20NxUtRdc2HcQ==
UI-OutboundReport: notjunk:1;M01:P0:aAa9JdDOidM=;wuj+1+c/EYYckU/AJrRQS5ODpgA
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/14/26 10:57, Balaji Selvanathan wrote:
> There is no easy way to see which firmware images a capsule can actually
> target on a given board. Especially on platforms that build their
> fw_images[] table at runtime, since the set of images vary per board.
>=20
> Add "efidebug capsule images", which walks the installed Firmware
> Management Protocol handles and prints the image descriptors each one
> reports, along with the image index, name and type GUID. This is the
> same information capsule matching looks at, so it doubles as a quick way
> to check the GUIDs in a capsule line up with what the board expects
> before attempting an update.
>=20
> Add a sandbox test, test_efi_capsule_fw6, which checks the images listed
> on sandbox.
>=20
> Add doc/usage/cmd/efidebug.rst, which for now only covers this
> sub-command, and mention the command in the capsule update documentation=
.
>=20
> Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
> ---
> Changes in v2:
> - Split out of the "efi_loader: track capsule last attempt status for
>    ESRT" series, as it does not depend on the last attempt tracking
> - Add doc/usage/cmd/efidebug.rst documenting the new subcommand and
>    link it from doc/develop/uefi/uefi.rst (Heinrich)
> - Add a sandbox test, test_efi_capsule_fw6
> - Link to v1: https://lore.kernel.org/r/20260813-efi-esrt-last-attempt-v=
1-4-3be172f47d9d@oss.qualcomm.com
> ---
>   MAINTAINERS                                        |   1 +
>   cmd/efidebug.c                                     | 102 +++++++++++++=
++++++++
>   doc/develop/uefi/uefi.rst                          |   4 +
>   doc/usage/cmd/efidebug.rst                         |  57 ++++++++++++
>   .../test_efi_capsule/test_capsule_firmware_raw.py  |  22 +++++
>   5 files changed, 186 insertions(+)
>=20
> diff --git a/MAINTAINERS b/MAINTAINERS
> index e1379a6a3e7..b789e1a7fb5 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -1034,6 +1034,7 @@ F:	doc/api/efi.rst
>   F:	doc/develop/uefi/*
>   F:	doc/mkeficapsule.1
>   F:	doc/usage/bootefi.rst

Neither the line above nor the file exists.
There is a file doc/usage/cmd/bootefi.rst.

Reviewed-by: Heinrich Schuchardt <xypron.glpk@gmx.de>

> +F:	doc/usage/cmd/efidebug.rst
>   F:	drivers/rtc/emul_rtc.c
>   F:	include/capitalization.h
>   F:	include/charset.h
> diff --git a/cmd/efidebug.c b/cmd/efidebug.c
> index e55de04c699..a9e445d03fa 100644
> --- a/cmd/efidebug.c
> +++ b/cmd/efidebug.c
> @@ -294,6 +294,104 @@ static int do_efi_capsule_res(struct cmd_tbl *cmdt=
p, int flag,
>   	return CMD_RET_SUCCESS;
>   }
>  =20
> +/**
> + * do_efi_capsule_images() - list firmware images updatable by capsule
> + *
> + * @cmdtp:	Command table
> + * @flag:	Command flag
> + * @argc:	Number of arguments
> + * @argv:	Argument array
> + * Return:	CMD_RET_SUCCESS on success, CMD_RET_FAILURE on failure
> + *
> + * Implement efidebug "capsule images" sub-command.
> + * Walk every Firmware Management Protocol instance and print the image
> + * descriptors it reports, i.e. the firmware images a capsule can targe=
t
> + * on this board along with their name, index and type GUID.
> + *
> + *     efidebug capsule images
> + */
> +static int do_efi_capsule_images(struct cmd_tbl *cmdtp, int flag,
> +				 int argc, char * const argv[])
> +{
> +	struct efi_firmware_management_protocol *fmp;
> +	struct efi_firmware_image_descriptor *image_info, *desc;
> +	efi_uintn_t info_size, descriptor_size, no_handles;
> +	u32 descriptor_version, package_version;
> +	u16 *package_version_name;
> +	u8 descriptor_count;
> +	efi_handle_t *handles;
> +	efi_status_t ret;
> +	int i, j;
> +
> +	if (argc !=3D 1)
> +		return CMD_RET_USAGE;
> +
> +	ret =3D EFI_CALL(efi_locate_handle_buffer(BY_PROTOCOL,
> +						&efi_guid_firmware_management_protocol,
> +						NULL, &no_handles, &handles));
> +	if (ret !=3D EFI_SUCCESS || no_handles =3D=3D 0) {
> +		printf("No firmware images found\n");
> +		return CMD_RET_SUCCESS;
> +	}
> +
> +	printf("Image Index    Firmware Name         Image Type GUID\n");
> +	printf("=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D    =3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D\n");
> +
> +	for (i =3D 0; i < no_handles; i++) {
> +		struct efi_handler *handler;
> +
> +		ret =3D efi_search_protocol(handles[i],
> +					  &efi_guid_firmware_management_protocol,
> +					  &handler);
> +		if (ret !=3D EFI_SUCCESS)
> +			continue;
> +		fmp =3D handler->protocol_interface;
> +
> +		info_size =3D 0;
> +		image_info =3D NULL;
> +		descriptor_version =3D 0;
> +		descriptor_count =3D 0;
> +		descriptor_size =3D 0;
> +		package_version =3D 0;
> +		package_version_name =3D NULL;
> +		ret =3D EFI_CALL(fmp->get_image_info(fmp, &info_size, image_info,
> +						   &descriptor_version,
> +						   &descriptor_count,
> +						   &descriptor_size,
> +						   &package_version,
> +						   &package_version_name));
> +		if (ret !=3D EFI_BUFFER_TOO_SMALL)
> +			continue;
> +
> +		image_info =3D malloc(info_size);
> +		if (!image_info)
> +			continue;
> +
> +		ret =3D EFI_CALL(fmp->get_image_info(fmp, &info_size, image_info,
> +						   &descriptor_version,
> +						   &descriptor_count,
> +						   &descriptor_size,
> +						   &package_version,
> +						   &package_version_name));
> +		if (ret =3D=3D EFI_SUCCESS &&
> +		    descriptor_version =3D=3D EFI_FIRMWARE_IMAGE_DESCRIPTOR_VERSION) =
{
> +			for (j =3D 0, desc =3D image_info; j < descriptor_count;
> +			     j++, desc =3D (void *)desc + descriptor_size)
> +				printf("%11d    %-21ls %pUl\n",
> +				       desc->image_index,
> +				       desc->image_id_name ? desc->image_id_name : u"",
> +				       &desc->image_type_id);
> +		}
> +
> +		efi_free_pool(package_version_name);
> +		free(image_info);
> +	}
> +
> +	efi_free_pool(handles);
> +
> +	return CMD_RET_SUCCESS;
> +}
> +
>   static struct cmd_tbl cmd_efidebug_capsule_sub[] =3D {
>   	U_BOOT_CMD_MKENT(update, CONFIG_SYS_MAXARGS, 1, do_efi_capsule_update=
,
>   			 "", ""),
> @@ -309,6 +407,8 @@ static struct cmd_tbl cmd_efidebug_capsule_sub[] =3D=
 {
>   #endif
>   	U_BOOT_CMD_MKENT(result, CONFIG_SYS_MAXARGS, 1, do_efi_capsule_res,
>   			 "", ""),
> +	U_BOOT_CMD_MKENT(images, CONFIG_SYS_MAXARGS, 1, do_efi_capsule_images,
> +			 "", ""),
>   };
>  =20
>   /**
> @@ -1618,6 +1718,8 @@ U_BOOT_LONGHELP(efidebug,
>   	"  - show capsule information\n"
>   	"efidebug capsule result [<capsule result var>]\n"
>   	"  - show a capsule update result\n"
> +	"efidebug capsule images\n"
> +	"  - list firmware images updatable by capsule\n"
>   #ifdef CONFIG_EFI_ESRT
>   	"efidebug capsule esrt\n"
>   	"  - print the ESRT\n"
> diff --git a/doc/develop/uefi/uefi.rst b/doc/develop/uefi/uefi.rst
> index 6fd1db6606d..cf30da48154 100644
> --- a/doc/develop/uefi/uefi.rst
> +++ b/doc/develop/uefi/uefi.rst
> @@ -490,6 +490,10 @@ following command::
>  =20
>       dfu list
>  =20
> +The images a board exposes for capsule updates, together with their ima=
ge
> +index, name and image type GUID, can be listed with the *efidebug capsu=
le
> +images* command, see :doc:`/usage/cmd/efidebug`.
> +
>   When the FWU Multi Bank Update feature is enabled on the platform, the
>   image index is used only to identify the image index with the image
>   GUID. The image index would not correspond to the dfu alt number. This
> diff --git a/doc/usage/cmd/efidebug.rst b/doc/usage/cmd/efidebug.rst
> new file mode 100644
> index 00000000000..bfedd64a6c5
> --- /dev/null
> +++ b/doc/usage/cmd/efidebug.rst
> @@ -0,0 +1,57 @@
> +.. SPDX-License-Identifier: GPL-2.0-only
> +.. Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
> +
> +.. index::
> +   single: efidebug (command)
> +
> +efidebug command
> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> +
> +Synopsis
> +--------
> +
> +::
> +
> +    efidebug capsule images
> +
> +Description
> +-----------
> +
> +The *efidebug* command provides debugging access to the UEFI sub-system=
.
> +Only the *capsule images* sub-command is described here.
> +
> +efidebug capsule images
> +~~~~~~~~~~~~~~~~~~~~~~~
> +
> +List the firmware images that can be updated by a capsule on this board=
.
> +The command walks all instances of the Firmware Management Protocol (FM=
P)
> +and prints the image descriptors each of them reports: the image index,=
 the
> +firmware name and the image type GUID.
> +
> +The image type GUID is what the GUID in a capsule has to match for the
> +capsule to be applied to the image. It can be used to check the GUIDs i=
n a
> +capsule against what the board expects before attempting an update.
> +
> +Example
> +-------
> +
> +::
> +
> +    =3D> efidebug capsule images
> +    Image Index    Firmware Name         Image Type GUID
> +    =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D    =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> +              1    SANDBOX-UBOOT         985f2937-7c2e-5e9a-8a5e-8e0633=
12964b
> +              2    SANDBOX-UBOOT-ENV     9e339473-c2eb-530a-a69b-0cd6bb=
bed40e
> +
> +Configuration
> +-------------
> +
> +The *efidebug* command is enabled by CONFIG_CMD_EFIDEBUG=3Dy. The list =
is only
> +available if a capsule firmware update method is enabled, for example w=
ith
> +CONFIG_EFI_CAPSULE_FIRMWARE_RAW=3Dy.
> +
> +Return value
> +------------
> +
> +The return value $? is 0 (true) on success, 1 (false) on failure. If no
> +firmware image is found, a message is printed and the return value is 0=
.
> diff --git a/test/py/tests/test_efi_capsule/test_capsule_firmware_raw.py=
 b/test/py/tests/test_efi_capsule/test_capsule_firmware_raw.py
> index b8cb483b380..1ca3dd92e6d 100644
> --- a/test/py/tests/test_efi_capsule/test_capsule_firmware_raw.py
> +++ b/test/py/tests/test_efi_capsule/test_capsule_firmware_raw.py
> @@ -238,3 +238,25 @@ class TestEfiCapsuleFirmwareRaw:
>               check_file_removed(ubman, disk_img, capsule_files)
>  =20
>               verify_content(ubman, '100000', 'u-boot:Old')
> +
> +    def test_efi_capsule_fw6(
> +            self, u_boot_config, ubman, efi_capsule_data):
> +        """ Test Case 6
> +        List the firmware images updatable by capsule with
> +        'efidebug capsule images' and check the images sandbox exposes
> +        for raw capsule updates
> +        """
> +        ubman.restart_uboot()
> +
> +        output =3D ubman.run_command('efidebug capsule images')
> +
> +        # ensure that SANDBOX-UBOOT and SANDBOX-UBOOT-ENV are both list=
ed,
> +        # along with the image index each one is exposed at.
> +        assert '1' in output and 'SANDBOX-UBOOT' in output
> +        assert '2' in output and 'SANDBOX-UBOOT-ENV' in output
> +
> +        # ensure that SANDBOX_UBOOT_IMAGE_GUID is reported.
> +        assert '985f2937-7c2e-5e9a-8a5e-8e063312964b' in output
> +
> +        # ensure that SANDBOX_UBOOT_ENV_IMAGE_GUID is reported.
> +        assert '9e339473-c2eb-530a-a69b-0cd6bbbed40e' in output
>=20
> ---
> base-commit: 36c377b9859ffb53eb1e39ea31e8d96d1e0fe1e5
> change-id: 20261114-efidebug-capsule-images-8ffa3b8a7ae8
>=20
> Best regards,

