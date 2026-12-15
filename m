Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BAB0606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 09:42:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=VchYLXRi;
	dkim=pass (2048-bit key, unprotected) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=kL9UwlhA
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A5AFD6079F;
	Tue, 15 Dec 2026 09:42:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fk1IKUMIoI3z; Tue, 15 Dec 2026 09:42:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9B94A60649
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797327723;
	b=syNmcz8R1ve81EnzJzQ1USJkJOx+zTto9cjK+fddcNDtu70uoOqkb+RavCIaygUoSrMV
	 +r9kPGFZcuhj+6hP8rE+zNH6RdB/OKhlV4TlmkK5A5wv17AraZ+BzdTLBPZ0TPsFAgHQE
	 ZC7e/t9Q0518Zmy6lMpLWU9882CPyKEYoOzUNq/WlRIBP509XEcT8nAnjj22nfzVoaGTo
	 1hdBAMJFfrUylOzDpBpLg/d0l+U0WJtxhsakca9E518XM1cP5xdu9anhneJmh+6r12ffW
	 XfToA84z3fZUNnXfPo3mLrhp0zgBRM87iBgZ9qkYxlXkwZsl9rzGNaVexsyVBRtVCfQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797327723;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Lb+LZY1+thqSUe5WS88hxsULKhG6Ek6w+ppGprYMA0g=;
	b=Z0QofJ/1CnJ0OU1FqRp84xuoIhcFUByInL74mD29F2lQnztEK1jSY18Knr+3ZNxOYgbU
	 H63yp5Sgm6/vJNXHDQfePr4w3L3lKfzEoTStKd6gX+EugQ3rUg5s8ifpdqY5tHTFgwMxd
	 oGohrYHi8KROem95siihmKgnq+6Nr7cnB0h835F6KhMBGw87pnocZVG1KA0XSnR4I89SJ
	 xDAMd8KRJkzrSJ3uB5iv4Ymk3byGMYZS0StEqVgtjPbyZnwW8t3Raan2hJiyU25/j5+2+
	 ua10p4Oy/qYj4QmHksH/vDmICyrWKiTp9liXtkpmkBFu660K+5Qfurki7tOJIXYvEcA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797327723;
	bh=Lb+LZY1+thqSUe5WS88hxsULKhG6Ek6w+ppGprYMA0g=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=VchYLXRiEsnkCHJ4p+XGe/SiQ77dP+auksgIo6cYTi/XXWjC1uP1ydrBYSQ/EBbDL
	 Vk73evlUFGE0TZCHv96Mw3IUw/Qu3vTQUKX0Mumyhg/hfTRiI2tQU7VeLF/sWrzwnS
	 iMPKE8CmDXRSp1YnNDo+fEHkBHQObCQXx7x8vCe5rFJAFtxJ+/Tcir1FctmTL5gNi9
	 DBC1TBs6grHD7OSo/vtvHl8Kie/PBXyJgVcG4i65BjQ5FWucuWPdXxVlZk19wryETT
	 AEewwXKPTLymVNN9Rf0qdBx0cF1kK194RFkeMa3OvQbr6TXc8VT2XF6I6++Lk2pdv6
	 1C91fKil3dDwA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9B94A60649;
	Tue, 15 Dec 2026 09:42:03 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 35EA31A6
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:42:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 26F7C40663
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:42:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0DFMs2p_t_Ha for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 09:42:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D8FDF40652
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::62d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::62d; helo=mail-ej1-x62d.google.com;
 envelope-from=alchark@flipper.net; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=flipper.net
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256
 header.s=google header.b=kL9UwlhA
Received: from mail-ej1-x62d.google.com (mail-ej1-x62d.google.com
 [IPv6:2a00:1450:4864:20::62d])
 by smtp4.osuosl.org (Postfix) with ESMTPS id D8FDF40652
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:42:00 +0000 (UTC)
Received: by mail-ej1-x62d.google.com with SMTP id
 a640c23a62f3a-c5272b99fabso81498766b.2
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 01:42:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=flipper.net; s=google; t=1797327718; x=1797932518;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Lb+LZY1+thqSUe5WS88hxsULKhG6Ek6w+ppGprYMA0g=;
 b=kL9UwlhAVRNmYOSWVH4yezdsvTN1u4CKRzKVzjJXy9zW0yRnucBM+1NiMw/UxlhhJZ
 7xeSPdcwOdMb3JB9f0VSZG7DfW07EIXFWfG0G589+Jdeyoqh0aEHoTJmoTsjgqV9JXi0
 iBkGJ1qE9eZVKbd6ahdPItYDjuKh01r5FL70ECh7d6WR9l6XdNU+9PPMRu6A0BpyLovL
 UROVB/PfRZo342hpzWhfsl7o1hrEH4blXD+dJu1IJgwt4/uAM6CPdqjocvdIvAH8YEjy
 SYwyXF7VitU40bpMElZkr7NgBI+oyvy6o/suqMsU+XcrVsw3x1hqygcdL6Oyjq5TUlBM
 5whA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797327718; x=1797932518;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Lb+LZY1+thqSUe5WS88hxsULKhG6Ek6w+ppGprYMA0g=;
 b=YO4SGo8vQhWQKcWYxm+ouCR3k1khHQ+SKjYpeqFp670h2tOsjL8kWGEWJTVSbZyBgQ
 6PziQwRuphtHipqnMKecoq5fP1+m4+eBH0JX1dYnU7t3Bkx1LOdoaA0KflNVU9xMbAn2
 8wXKFAyHHMI/3q5+WCaHev2bnPBgqrA4PLekWz+gmmb1uNQqF82BkgbgY42fdc5yghnd
 hOZGON8rjeTuJJeWsSoGchcNPm5x9N+D1OWNB94VADszWYleboyze0jK/5+SKQz6H45S
 q8D7tgO6d6O3pICFP4ExqtC/KfhlR6QY9ZmLs9RTIU8edX9LB88emBEiSJHHdK1GPIPI
 5IpA==
X-Gm-Message-State: AB4q+uH3SzV7NF1r/7GS+orCY11lxSlHyFR+RVG0OnWpf5Wp0xRIsDjd
 jet3R5Avt8edu8dPA4Zp3mGbyEHiimOyTKK/Aj1yEDAQaS/anjWpeI7eTqV9xsK7zhXUFQ6UQqw
 GZqsYvFLMJtQZY0JDfyPrcXk/ukE8+qNvoFHGebfNkA==
X-Gm-Gg: AZFdTZfqXR6kUO3QW0gDuln+Ud8xldtkkEIOHEJ5jIlpoRbRcYZ9WObJFb4p88SbHqm
 uumpeGB4n9yrKXbTV4S582KKTXpqS/FLQH0YkSZf++ntH6QtGq8GffN6piIvGg2K8I/ITVEI0WC
 NOMX90gSDs/u9gdPPVH5oF8k3KsUkz3a6P1XOxB5hlzLSOadHbaXA2u813go5cYp2wDcIt0jbX7
 lPkHg4MMVRmAepQSW0dZ6CpELGJg4RYbgMQ5QjOEgZECGo/hQT4biJfrMz9Lxdbq80+4SJHQvA1
 DWRifo2YQ231PDAyfyqPmrX0hS3aVM6wO+61KOV/FVWDoERqBSxLOF5+xM58dCrVKYxy5WZ4zEo
 oR+HoAjn+YCkbiLYphX0Zxz2tLmkArpcYu8q58dhyW96cdCwEl0Af4ySQLIR5W4fK9W/CI1B1Wo
 9htannMv8jFH1kywHApB4uTRQl9kjIEvGu07Ut
X-Received: by 2002:a17:907:3f8a:b0:c46:b9b0:8e8f with SMTP id
 a640c23a62f3a-c564b2d90e3mr144011166b.41.1797327718529; Tue, 15 Dec 2026
 01:41:58 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215-spl_ufs-v6-0-4059f4af7bfc@oss.qualcomm.com>
 <20261215-spl_ufs-v6-6-4059f4af7bfc@oss.qualcomm.com>
In-Reply-To: <20261215-spl_ufs-v6-6-4059f4af7bfc@oss.qualcomm.com>
From: Alexey Charkov <alchark@flipper.net>
Date: Tue, 15 Dec 2026 13:41:50 +0400
X-Gm-Features: Aa3M54ruZjugat2NKVDd80ehDBQf3Zl5JribUssz2zqTyI6zCm54CT_zKMo0hiU
Message-ID: <CAKTNdwGvSdX+enQ_tNahMHtTvzjj=1qeMHR8k4FDeaTwuw=K7Q@mail.gmail.com>
Subject: Re: [PATCH v6 6/6] spl: ufs: add partition-based U-Boot loading
 support
To: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Cc: u-boot@lists.u-boot-project.org, Simon Glass <sjg@chromium.org>, 
 Sumit Garg <sumit.garg@kernel.org>, u-boot-qcom@groups.io, 
 Tom Rini <trini@konsulko.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Bhupesh Sharma <bhupesh.linux@gmail.com>,
 Neha Malcom Francis <n-francis@ti.com>, 
 Johan Jonker <jbx6244@gmail.com>, Casey Connolly <casey.connolly@linaro.org>, 
 Carlo Caione <ccaione@baylibre.com>, Anshul Dalal <anshuld@ti.com>, 
 Petr Hodina <petr.hodina@protonmail.com>, Michael Srba <Michael.Srba@seznam.cz>,
 Jonas Karlman <jonas@kwiboo.se>, Quentin Schulz <u-boot@0leil.net>, 
 Kever Yang <kever.yang@rock-chips.com>, 
 Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>, 
 David Lechner <dlechner@baylibre.com>, Heinrich Schuchardt <xypron.glpk@gmx.de>,
 Peng Fan <peng.fan@nxp.com>, Daniel Golle <daniel@makrotopia.org>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Martin Herren <sputnik@on-the-web.ch>, Julien Masson <jmasson@baylibre.com>, 
 =?UTF-8?B?SsO2cmcgU29tbWVy?= <joerg@jo-so.de>, 
 Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>, 
 Bastien Curutchet <bastien.curutchet@bootlin.com>,
 Denis Mukhin <dmukhin@ford.com>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 10:23=E2=80=AFAM Balaji Selvanathan
<balaji.selvanathan@oss.qualcomm.com> wrote:
>
> Refactor spl_ufs.c to load U-Boot either from a raw sector offset or
> from a named or numbered partition, depending on the
> SPL_UFS_RAW_U_BOOT_USE_SECTOR/SPL_UFS_RAW_U_BOOT_USE_PARTITION/
> SPL_UFS_RAW_U_BOOT_USE_PARTITION_NAME choice.
>
> Move the sector-based loading out of spl_ufs_load_image() into
> ufs_load_image_raw_sector(), and add ufs_load_image_raw_partition(),
> which looks the partition up by name or by number, as selected, and
> fails if it is not found. spl_ufs_load_image() scans the SCSI bus, gets
> the block device and calls the helper for the selected method.
>
> Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
> ---
> Changes in v6:
> - Look the partition up by name or by number depending on the Kconfig
>   choice, and drop the fallback from name to number
> - Drop the dead #ifdef around the partition name check
>
> Changes in v5:
> - Drop the weak spl_ufs_boot_mode() hook, the boot mode switch and the
>   exported spl_ufs_load() wrapper, and always load in raw mode
> - Fix the partition number fallback, which IS_ENABLED() skipped
>   unless SPL_UFS_RAW_U_BOOT_PARTITION_NUM was 1
>
> Changes in v4:
> - No changes
>
> Changes in v3:
> - Renamed h_spl_load_read to spl_ufs_load_read
> - Simplified partition selection logic in ufs_load_image_raw_partition
>
> Changes in v2:
> - Refactored the codes in common/spl/spl_ufs.c to use helper functions
>   to make the codes readable and clear
> ---
>  common/spl/spl_ufs.c | 100 +++++++++++++++++++++++++++++++++++++++++----=
------
>  1 file changed, 82 insertions(+), 18 deletions(-)
>
> diff --git a/common/spl/spl_ufs.c b/common/spl/spl_ufs.c
> index cef1843f40f..b44fe5da38d 100644
> --- a/common/spl/spl_ufs.c
> +++ b/common/spl/spl_ufs.c
> @@ -3,15 +3,19 @@
>   * (C) Copyright 2025 Alexey Charkov <alchark@gmail.com>
>   */
>
> +#include <dm.h>
> +#include <log.h>
>  #include <spl.h>
>  #include <spl_load.h>
>  #include <scsi.h>
> -#include <errno.h>
> -#include <image.h>
> +#include <part.h>
> +#include <blk.h>
>  #include <linux/compiler.h>
> -#include <log.h>
> +#include <errno.h>
>
> -static ulong spl_ufs_load_read(struct spl_load_info *load, ulong off, ul=
ong size, void *buf)
> +/* Block read callback for spl_load framework */
> +static ulong spl_ufs_load_read(struct spl_load_info *load, ulong off,
> +                              ulong size, void *buf)
>  {
>         struct blk_desc *bd =3D load->priv;
>         lbaint_t sector =3D off >> bd->log2blksz;
> @@ -20,30 +24,90 @@ static ulong spl_ufs_load_read(struct spl_load_info *=
load, ulong off, ulong size
>         return blk_dread(bd, sector, count, buf) << bd->log2blksz;
>  }
>
> +/* Load image from raw sector */
> +static int ufs_load_image_raw_sector(struct spl_image_info *spl_image,
> +                                    struct spl_boot_device *bootdev,
> +                                    struct blk_desc *bd,
> +                                    unsigned long sector)
> +{
> +       struct spl_load_info load;
> +       int ret;
> +
> +       debug("spl: ufs: loading from sector 0x%lx\n", sector);
> +
> +       spl_load_init(&load, spl_ufs_load_read, bd, bd->blksz);
> +       ret =3D spl_load(spl_image, bootdev, &load, 0, sector << bd->log2=
blksz);
> +
> +       if (ret) {
> +               printf("%s: ufs block read error\n", __func__);
> +               log_debug("(error=3D%d)\n", ret);
> +               return ret;
> +       }
> +
> +       return 0;
> +}
> +
> +/* Find and load from partition */
> +#if defined(CONFIG_SPL_UFS_RAW_U_BOOT_USE_PARTITION) || \
> +       defined(CONFIG_SPL_UFS_RAW_U_BOOT_USE_PARTITION_NAME)
> +static int ufs_load_image_raw_partition(struct spl_image_info *spl_image=
,
> +                                       struct spl_boot_device *bootdev,
> +                                       struct blk_desc *bd)
> +{
> +       struct disk_partition part_info;
> +       int ret;
> +
> +#ifdef CONFIG_SPL_UFS_RAW_U_BOOT_USE_PARTITION_NAME
> +       debug("spl: ufs: trying partition name '%s'\n",
> +             CONFIG_SPL_UFS_RAW_U_BOOT_PARTITION_NAME);
> +       ret =3D part_get_info_by_name(bd, CONFIG_SPL_UFS_RAW_U_BOOT_PARTI=
TION_NAME,
> +                                   &part_info);

This option has no default, so it falls back to an empty string, which
matches any partition name. Is that intended? Might be worth a note
and/or explicit handling of that case.

> +#else
> +       debug("spl: ufs: trying partition number %d\n",
> +             CONFIG_SPL_UFS_RAW_U_BOOT_PARTITION);
> +       ret =3D part_get_info(bd, CONFIG_SPL_UFS_RAW_U_BOOT_PARTITION,
> +                           &part_info);
> +#endif
> +       if (ret < 0) {
> +               printf("spl: ufs: partition not found: %d\n", ret);
> +               return ret;
> +       }
> +
> +       debug("spl: ufs: found partition at 0x%lx\n", (ulong)part_info.st=
art);
> +
> +       return ufs_load_image_raw_sector(spl_image, bootdev, bd,
> +                                        part_info.start);
> +}
> +#endif
> +
>  static int spl_ufs_load_image(struct spl_image_info *spl_image,
>                               struct spl_boot_device *bootdev)
>  {
> -       unsigned long sector =3D CONFIG_SPL_UFS_RAW_U_BOOT_SECTOR;
>         int devnum =3D CONFIG_SPL_UFS_RAW_U_BOOT_DEVNUM;
> -       struct spl_load_info load;
>         struct blk_desc *bd;
> -       int err;
> +       int ret;
> +
> +       log_debug("spl: ufs: devnum=3D%d\n", devnum);
> +
> +       ret =3D scsi_scan(false);
> +       if (ret) {
> +               printf("spl: ufs: scsi scan failed: %d\n", ret);
> +               return ret;
> +       }
>
> -       /* try to recognize storage devices immediately */
> -       scsi_scan(false);

This makes scsi_scan failure fatal, which is a behavior change. Is
that intended? If so, it might be worth a separate patch or at least
an explicit mention of the rationale in the commit message. The SATA
loader doesn't fail here, so this introduces inconsistency.

>         bd =3D blk_get_devnum_by_uclass_id(UCLASS_SCSI, devnum);
> -       if (!bd)
> +       if (!bd) {
> +               printf("spl: ufs: could not get device %d\n", devnum);
>                 return -ENODEV;
> -
> -       spl_load_init(&load, spl_ufs_load_read, bd, bd->blksz);
> -       err =3D spl_load(spl_image, bootdev, &load, 0, sector << bd->log2=
blksz);
> -       if (err) {
> -               puts("spl_ufs_load_image: ufs block read error\n");
> -               log_debug("(error=3D%d)\n", err);
> -               return err;
>         }
>
> -       return 0;
> +#if defined(CONFIG_SPL_UFS_RAW_U_BOOT_USE_PARTITION) || \
> +       defined(CONFIG_SPL_UFS_RAW_U_BOOT_USE_PARTITION_NAME)
> +       return ufs_load_image_raw_partition(spl_image, bootdev, bd);
> +#else
> +       return ufs_load_image_raw_sector(spl_image, bootdev, bd,
> +                                        CONFIG_SPL_UFS_RAW_U_BOOT_SECTOR=
);
> +#endif

#ifdef's are such an eyesore, and they make tracing the execution flow
visually harder. Can we avoid them throughout this file?

Best regards,
Alexey
