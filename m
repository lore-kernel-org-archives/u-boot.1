Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4FA2606A31A
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 14:51:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=TwwGXpI8;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ECDA65Mp
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8EEB440C29;
	Thu, 10 Dec 2026 14:51:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6mYfljiOuZZ7; Thu, 10 Dec 2026 14:51:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4A16540C2C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796914305;
	b=cXVMEF2EugvVXRug54rik/5TcOpySA/QCrigeGDfFYMFRFG7fiPs7U2SkyLkMmFczw99
	 lHNWTd/cWLVXN5b7tNsc/25iHmAA9UYScYcV882poSD7B2XE16xlHc1p++ilfO5hOIFki
	 1MQ3dICAStB9BpneFCQGLLo/NvSuC+qjs5tzbNBL68AJCOWvVD/H/ZDoas1IRxbk7RC7p
	 vej/Wr+KrOBKmxSIWKahGzekfvvs2WUdwqI7IEVeHGSjh53cphSFhXdU25AOueomSou56
	 byh/cwSL40N6TYSZFbIEgv5G4u3SHvaMeL9zUkuEw6mfByAALv19cnz3A02HfCshiBg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796914305;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Comment:Received:Received:
	 Received:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding:
	 X-Virus-Scanned:X-Virus-Status:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=7ByjRXhLyuoi65SrTwJpt6kIfKPO0GZBBBh95a8lSB8=;
	b=dFUvyHrTpkiB1y3E0q+Ucxhdj/yQ+106q9zHCZ6Vbi2bwsYbVFurIkC5NIxOb1vlRfn1
	 7HrIrZUb3PDzUT4q9CrmFN4UPI9dcdfpGrWZEfWzrOGnBKbr7YinVb+ig8LMq0D/l/ys5
	 M36OnySt68rcPrTKqezyLEQgo2FJwNKOC+DKLQDa6NSIoeUi0dmnbhQSUlX2HCz5NKw+3
	 C8+lesI1lLv6pgecr39lO5sm4MXPpCZckSZvzsTYORMqQF4qBEF+iL9lkNMdiGcnehqq+
	 oUH0JqA2hYFRrKp9mf3bWLNS1bwOjA2TDz+9SCykOxaoIdDnHCgEzoM9t8FYazlcCbw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796914305;
	bh=7ByjRXhLyuoi65SrTwJpt6kIfKPO0GZBBBh95a8lSB8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=TwwGXpI8qQKYLpa8Jip7M6FUq2FSdh2NeSI8kkdJSr8mtZkqzLjcyp9KNmSQ0p3U2
	 hotk6fy+AC+mjwAo+GgNfBFUH35EBOBu21UqC6qS7y4b9XlGAziYWcNK68PEu7cXs1
	 beZ1dXo2NaGk0+MKuseElLZcgF5Hg2GdH9gTN2UjwjSz/S2roDq1mgvrUSUzI8FTfe
	 9RtcFfvgO7/7hbmNERir2PnmTkpacbDV25iFmndTOSCELVZK3hBwFvcn0fuLah93Uv
	 6lFcqHj66NzS3PN9Jgw2cHrXTJ4nGFDSqXhqRz/ciqxCdAxJ0vtiY7fv5DdVReUymT
	 dZMwH6wjf1/VQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4A16540C2C;
	Thu, 10 Dec 2026 14:51:45 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 06A8F325
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 14:51:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id ECCBD60A58
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 14:51:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fU0WqRYuODkQ for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 14:51:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 542C660AB0
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=85.214.62.61
X-Comment: SPF check N/A for local connections - client-ip=85.214.62.61;
 helo=phobos.denx.de; envelope-from=clamor95@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org; spf=fail smtp.mailfrom=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=ECDA65Mp
Received: from phobos.denx.de (phobos.denx.de [85.214.62.61])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 542C660AB0
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 14:51:41 +0000 (UTC)
Received: by phobos.denx.de (Postfix, from userid 109)
 id C1669847DF; Thu, 10 Dec 2026 15:51:38 +0100 (CET)
Received: from mail-dl1-x122d.google.com (mail-dl1-x122d.google.com
 [IPv6:2607:f8b0:4864:20::122d])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits))
 (No client certificate requested)
 by phobos.denx.de (Postfix) with ESMTPS id 57FDC83108
 for <u-boot@lists.denx.de>; Thu, 10 Dec 2026 15:51:31 +0100 (CET)
Authentication-Results: phobos.denx.de;
 dmarc=fail (p=none dis=none) header.from=gmail.com
Authentication-Results: phobos.denx.de;
 spf=pass smtp.mailfrom=clamor95@gmail.com
Received: by mail-dl1-x122d.google.com with SMTP id
 a92af1059eb24-18818daa3e7so575685c88.0
 for <u-boot@lists.denx.de>; Thu, 10 Dec 2026 06:51:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796914289; x=1797519089; darn=lists.denx.de;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=7ByjRXhLyuoi65SrTwJpt6kIfKPO0GZBBBh95a8lSB8=;
 b=ECDA65MpW+6L874CJLpcsB0D2ODzvlhhb8yNTOUjYrS94togs8TIePA47PkzRKlaKG
 R4+EQbqSo52m1tiQIm3/rpUS4Tut27sBf8Wduu7NB9k3yWVMsX4YusCpBSEQxceWLJrP
 FvRa+l6U3aeGDEBqOMkFtTsGp0KT92faBaQ9dW5tUDDLPCgJ6Z5f/IyynZJ7koh5IFOc
 IpJadTifBE8YxDs71rQ6JarHAKcXazVDMIHCX857TXcj9R7M1/rffHmqhtLNB7qezryd
 FFbq+LdET0J2QzcltrtC2rnQ4YrfwTQIInOPVqvULf+b6Yzh1PYwiebl0H3kVAvqxsLS
 1q+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796914289; x=1797519089;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=7ByjRXhLyuoi65SrTwJpt6kIfKPO0GZBBBh95a8lSB8=;
 b=Bdc7lPZNZxLvMOJWvbxg/7Mdxk0eYfC8sH3WwS2r1O5U7JXnFLHxIWl0aIF6T8Uisw
 qJh8WjzGr6c7DmDYCs/wO8wYOKW0x2Z2/gBnY8fj4xd0z+eXKUFhnvnPWsVslabiKvc3
 uGVUehQqVX6ApEl+uiR46qxN/xXrQrCVeJUG/SHmj1TK/zi4qNqHRBpZhTcYN/3oNch5
 SV+g6WUjOT569NR7yDneBpvq3cIWTAR3l5fxvpf6+eriuIjlQXQYBFIFB17n3SVCTyFu
 pKDeIhrK2XXvneMybZfZsCwOriaVc0UBce0/6sAgHT40A/Qfht2akYYsfZDU9oEUjRob
 2GLw==
X-Forwarded-Encrypted: i=1;
 AL+hErFN2A2ueqxJxOViu724el3XtqfQzoHhSscwPDc7SOU3LxrJDfUgiF+AaP5Wt1cBZI95Ud6xxhc=@lists.denx.de
X-Gm-Message-State: AB4q+uHxPLABcuLAGAmPMicIMp/mYCguniJReF71GBO5uCMCxtyqXR81
 7Qj3RaMxu5muSvoUgPUrVRlKsnz2gl1viJzEi/ZquC09z/x8LXJkcgR6/mX1WWsUDLsI5FfNHPU
 rbtdDKOv/K7kaV0PKnrBoT7T4tUVn5z0=
X-Gm-Gg: AZFdTZfY9eA2ERO8WhNLUtKdVWNUIpDUIX01I/8lvyxS6VER360+TCkrJrafVEcMbKu
 4nxdGxstyJrkRmh6FA7MNkJeeFU5MNI5jSkizt2bXcRb3MqBgtWpiakC23MGHvFBkACir2vVUCL
 oYtL5H0qa+ql0w70YcXefD2LOK0RV7HEVV8SG2CZ8fMUPsWPMGjiWcWAe2XzcT8XzDGiTFIYLWz
 S5sgz7atLtzUCfOc6/rYaT+oShfGbjDHcyoeY7vYa00Mm/UhBOYOuMFoGNZ2Xu6w2+88Wt6WzOV
 zwNbNofvTeq6cXdBdlDAUYpEKIFh3zGzrlNGQDZmSPfYNa40Y8CfZYKfv4DGneevO+3Ng3gwDjd
 q81E/L0/gPtQHU5b5tVPQpoNma1kUBIvntBmDQoUv5kldeF+Cs49q03CpjWS85pUHZQZl3q6lrl
 ARJcb6A8J0YJUnY4L5x2S5dAi8p3X9fw==
X-Received: by 2002:a05:693c:68dc:b0:386:d466:51f1 with SMTP id
 5a478bee46e88-389ccb867cemr2916714eec.4.1796914289129; Thu, 10 Dec 2026
 06:51:29 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261205100545.106967-1-clamor95@gmail.com>
 <20261205100545.106967-2-clamor95@gmail.com>
 <179676399294.839739.6764328372501882126.b4-review@b4>
 <xhkdbld5xnrlo.fsf@mkorpers-koolstof.csb>
In-Reply-To: <xhkdbld5xnrlo.fsf@mkorpers-koolstof.csb>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Thu, 10 Dec 2026 16:51:15 +0200
X-Gm-Features: Aa3M54rhMyFlFxMPclblBur7nAmVHDsIUZ5THED6Q6c9R14feRz_P1liBCucBc0
Message-ID: <CAPVz0n2K2zzCireomN0Ms_WDx4Dx6M0diL+umTi2DFPfqUZo2A@mail.gmail.com>
Subject: Re: [PATCH v2 1/9] fastboot: Add
 board_fastboot_flash/erase/get_part_info hooks
To: Mattijs Korpershoek <mkorpershoek@kernel.org>
Cc: Guillaume La Roque <glaroque@baylibre.com>,
 Thierry Reding <treding@nvidia.com>, 
 Tom Rini <trini@konsulko.com>, Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 =?UTF-8?Q?Jonas_Schw=C3=B6bel?= <jonasschwoebel@yahoo.de>, 
 Ion Agorria <ion@agorria.com>, Peter Geis <pgwipeout@gmail.com>,
 u-boot@lists.denx.de
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Virus-Scanned: clamav-milter 0.103.8 at phobos.denx.de
X-Virus-Status: Clean
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

=D1=87=D1=82, 10 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 16:2=
1 Mattijs Korpershoek <mkorpershoek@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
>
> Hi Svyatoslav,
>
> Thank your the patch.
>
> On Tue, Dec 08, 2026 at 22:06, Guillaume La Roque <glaroque@baylibre.com>=
 wrote:
>
> > Hi,
> >
> >
> >> This allows boards to intercept fastboot flash/erase and modify/change
> >> behavior according to board specifics like AES encryption or RSA signi=
ng.
> >> Add board_fastboot_get_part_info to provide info as fastboot tool quer=
ies
> >> during flash/erase.
> >>
> >> Signed-off-by: Ion Agorria <ion@agorria.com>
> >> Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
> >> ---
> >>  doc/android/fastboot.rst      | 28 ++++++++++++++
> >>  drivers/fastboot/fb_command.c | 70 ++++++++++++++++++++++++++++++++++=
+
> >>  drivers/fastboot/fb_getvar.c  | 30 +++++++++++++++
> >>  3 files changed, 128 insertions(+)
> >>
> >> diff --git a/doc/android/fastboot.rst b/doc/android/fastboot.rst
> >> index 8e15f287f9b4..e97a20365a7c 100644
> >> --- a/doc/android/fastboot.rst
> >> +++ b/doc/android/fastboot.rst
> >> @@ -331,6 +331,34 @@ In this case, ``cmd_parameter`` argument of the f=
unction ``fastboot_oem_board()`
> >>  will contain string "write_bootloader" and ``data`` argument is a poi=
nter to
> >>  fastboot input buffer, which contains the contents of bootloader.img =
file.
> >>
> >> +Adding Custom Flashing/Erasing Hooks
> >> +^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
> >> +
> >> +U-Boot allows adding a custom hook that intercepts fastboot flash and=
 erase
> >> +commands for partitions requiring special handling. The hook requires
> >> +FASTBOOT_FLASH to be enabled and is implemented via the ``board_fastb=
oot_flash()``,
> >> +``board_fastboot_erase()``, and ``board_fastboot_get_part_info()`` he=
lpers.
> >> +
> >> +``board_fastboot_flash()`` and ``board_fastboot_erase()`` intercept f=
lash and erase
> >> +operations. The ``char *cmd_parameter`` argument contains the partiti=
on name and
> >> +should be used to determine which partition to operate on, even if it=
 is not a
> >> +physical partition. For example, Tegra devices require the bootloader=
 to be
> >> +encrypted with the internal AES engine (for production devices pre-Te=
gra 4) and
> >> +the BCT to be decrypted, updated, and re-encrypted. This hook lets yo=
u perform
> >> +this operation seamlessly for the end user via just::
> >> +
> >> +    $ fastboot flash bootloader u-boot-dtb-tegra.bin
> >> +
> >> +``board_fastboot_get_part_info()`` reports the size of special partit=
ions. For
> >> +example, Tegra devices use boot0/boot1 to store the bootloader and BC=
T. This
> >> +allows exposing the entire mmcblk0 to the user without risking the bo=
ot chain,
> >> +while none of those special partitions can be exposed through standar=
d means.
> >> +This helper resolves that limitation.
> >> +
> >> +Helpers that handle the request must return 0, after which no further=
 handlers
> >> +for this parameter are called. Returning -ENOTSUPP continues normal e=
xecution,
> >> +while returning a negative error code (-error) aborts.
>
> This looks good and is very helpful for other implementers. Thank you.
>
> >> +
> >>  References
> >>  ----------
> >>
> >> diff --git a/drivers/fastboot/fb_command.c b/drivers/fastboot/fb_comma=
nd.c
> >> index 63b0f5705fe3..8a336913839f 100644
> >> --- a/drivers/fastboot/fb_command.c
> >> +++ b/drivers/fastboot/fb_command.c
> >> @@ -27,6 +27,49 @@
> >>
> >>  #define FASTBOOT_DOT_LINE_WIDTH_DEFAULT     74
> >>
> >> +/**
> >> + * board_fastboot_flash() - board-specific hook for flashing
> >> + *
> >> + * @cmd_parameter: Pointer to command parameter
> >> + * @download_buffer: Pointer to fastboot download parameter
> >> + * @download_bytes: Size of downloaded file in bytes
> >> + * @response: Pointer to fastboot response buffer
> >> + *
> >> + * Implement a board-specific hook for partitions that require specif=
ic
> >> + * treatment, such as encryption, dependency updates, etc.
> >> + *
> >> + * This call is triggered first, before any other fastboot flash help=
ers.
> >> + *
> >> + * Return: 0 on success, or a negative errno on failure, which will t=
rigger an
> >> + * abort of any fastboot flash events. Returning -ENOTSUPP will not t=
rigger a
> >> + * stop of fastboot flash events.
> >> + */
> >> +__weak int board_fastboot_flash(char *cmd_parameter, void *download_b=
uffer,
> >> +                            u32 download_bytes, char *response)
> >> +{
> >> +    return -ENOTSUPP;
> >> +}
> >> +
> >> +/**
> >> + * board_fastboot_erase() - board-specific hook for erasing
> >> + *
> >> + * @cmd_parameter: Pointer to command parameter
> >> + * @response: Pointer to fastboot response buffer
> >> + *
> >> + * Implement a board-specific hook for partitions that require specif=
ic
> >> + * treatment, such as dependency updates, flags setting, etc.
> >> + *
> >> + * This call is triggered first, before any other fastboot erase help=
ers.
> >> + *
> >> + * Return: 0 on success, or a negative errno on failure, which will t=
rigger an
> >> + * abort of any fastboot erase events. Returning -ENOTSUPP will not t=
rigger a
> >> + * stop of fastboot erase events.
> >> + */
> >> +__weak int board_fastboot_erase(const char *cmd_parameter, char *resp=
onse)
> >> +{
> >> +    return -ENOTSUPP;
> >> +}
> >> +
> >>  /**
> >>   * image_size - final fastboot image size
> >>   */
> >> @@ -458,9 +501,23 @@ void fastboot_data_complete(char *response)
> >>   */
> >>  static void __maybe_unused flash(char *cmd_parameter, char *response)
> >>  {
> >> +    int ret;
> >> +
> >>      if (flashing_refuse_if_locked(response))
> >>              return;
> >>
> >> +    if (CONFIG_IS_ENABLED(FASTBOOT_FLASH)) {
> >
> > not needed flash was enable only if FASTBOOT_FLASH is set.
>
> Agreed with Guillaume, do we have to add __maybe_unused to
> board_fastboot_*() ?
>
> >
> >> +            ret =3D board_fastboot_flash(cmd_parameter, fastboot_buf_=
addr,
> >> +                                       image_size, response);
> >> +            if (!ret)
> >> +                    return;
> >> +
> >> +            if (ret && ret !=3D -ENOTSUPP) {
> >> +                    pr_debug("board_fastboot_flash failed with %d", r=
et);
> >> +                    return;
> >> +            }
> >> +    }
> >> +
> >>      if (CONFIG_IS_ENABLED(FASTBOOT_FLASH_BLOCK))
> >>              fastboot_block_flash_write(cmd_parameter, fastboot_buf_ad=
dr,
> >>                                         image_size, response);
> >> @@ -489,6 +546,19 @@ static void __maybe_unused flash(char *cmd_parame=
ter, char *response)
> >>   */
> >>  static void __maybe_unused erase_partition(const char *name, char *re=
sponse)
> >>  {
> >> +    int ret;
> >> +
> >> +    if (CONFIG_IS_ENABLED(FASTBOOT_FLASH)) {
> >
> > Same here
> >
> >> +            ret =3D board_fastboot_erase(name, response);
> >> +            if (!ret)
> >> +                    return;
> >> +
> >> +            if (ret && ret !=3D -ENOTSUPP) {
> >> +                    pr_debug("board_fastboot_flash failed with %d", r=
et);
> > nit flash instead of erase
> >> +                    return;
> >> +            }
> >> +    }
> >> +
> >
> > erase_partition() is also called by flashing_wipe_userdata(), for
> > "userdata" and "metadata" on every lock state change. A board hook
> > that returns 0 for those without erasing them would skip that wipe.
> > Could you mention it in the kernel-doc, so boards know this hook is
> > on that path too?
>
> Yes, maybe we can add something in the lines of:
>
> """
> board_fastboot_erase() will also be called via flashing_wipe_userdata().
> To make sure that userdata/metadata are erased, you should
> return -ENOTSUPP in your board specific handler.
> """
>
> To the doc of board_fastboot_erase(), after
> "This call is triggered first, before any other fastboot erase helpers."
>
> With both Guillaume's remarks fixed, please add
>
> Reviewed-by: Mattijs Korpershoek <mkorpershoek@kernel.org>
>
> And feel free to take the fastboot patch through tegra.
>
> Do please let me know when this gets picked up though (for example by
> including me in your pull request to Tom) as there are quite some
> in-flight series on fastboot.
> I anticipate conflicts.
>

I will resend v3 with this commit only asap, so that you could pick it
via your tree, would that be okay? The rest of commits will go through
Tegra tree.

> Thanks
> Mattijs
>
> >
> > Guillaume
> >
> >>      if (CONFIG_IS_ENABLED(FASTBOOT_FLASH_BLOCK))
> >>              fastboot_block_erase(name, response);
> >>
> >> diff --git a/drivers/fastboot/fb_getvar.c b/drivers/fastboot/fb_getvar=
.c
> >> index a85e1b0915a8..fee269b5d856 100644
> >> --- a/drivers/fastboot/fb_getvar.c
> >> +++ b/drivers/fastboot/fb_getvar.c
> >> @@ -32,6 +32,30 @@ static void getvar_is_userspace(char *var_parameter=
, char *response);
> >>  static void getvar_unlocked(char *var_parameter, char *response);
> >>  #endif
> >>
> >> +/**
> >> + * board_fastboot_get_part_info() - board-specific hook to get partit=
ion size
> >> + *
> >> + * @part_name: Info for which partition name to look for
> >> + * @response: Pointer to fastboot response buffer
> >> + * @size: If not NULL, will contain partition size
> >> + *
> >> + * Implement a board-specific size check hook for partitions that req=
uire
> >> + * specific treatment, such as composed or hidden partitions etc.
> >> + *
> >> + * This call is triggered first, before any other fastboot get_part_i=
nfo
> >> + * helpers.
> >> + *
> >> + * Return: the partition number on match (starting on 0), -1 on no ma=
tch, or
> >> + * a negative errno on failure, which will trigger an abort of any fa=
stboot
> >> + * get_part_info events. Returning -ENOTSUPP will not trigger a stop =
of
> >> + * fastboot get_part_info events.
> >> + */
> >> +__weak int board_fastboot_get_part_info(const char *part_name, char *=
response,
> >> +                                    size_t *size)
> >> +{
> >> +    return -ENOTSUPP;
> >> +}
> >> +
> >>  static const struct {
> >>      const char *variable;
> >>      bool list;
> >> @@ -125,6 +149,12 @@ static int getvar_get_part_info(const char *part_=
name, char *response,
> >>      struct disk_partition disk_part;
> >>      struct part_info *part_info;
> >>
> >> +    if (CONFIG_IS_ENABLED(FASTBOOT_FLASH)) {
> >
> > same here
> >
> >
> >> +            r =3D board_fastboot_get_part_info(part_name, response, s=
ize);
> >> +            if (r !=3D -ENOTSUPP)
> >> +                    return r;
> >> +    }
> >> +
> >>      if (CONFIG_IS_ENABLED(FASTBOOT_FLASH_BLOCK)) {
> >>              r =3D fastboot_block_get_part_info(part_name, &dev_desc, =
&disk_part,
> >>                                               response);
> > Guillaume
> >
> > Regards,
> > Guillaume
> >
> > --
> > Guillaume La Roque <glaroque@baylibre.com>
