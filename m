Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2687606A31D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 14:56:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=qTGyANfx;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U1xBlV9D
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B332782254;
	Wed, 16 Dec 2026 14:56:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hR3hqQbHo2xz; Wed, 16 Dec 2026 14:56:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BB0A082227
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797432993;
	b=QzJ0BwpZQ+QE0Uq5JmBi9E4fFnAQCocG+5aqa3QosilC1+C7WRd8QsL+VmwEAkWhZtck
	 lnI8ft9Ge/rWuPXwKJWB6rOgHlegi9B0U0D5WYQjNdtSg5pweyM5ijTjo2iuyIR+BVhJZ
	 YBtw2ekyfsr+8eJzguNZYzXUYGHBqULvYJn8pjGCoK46GToVwSw5trPELCVmwmkzENmNB
	 VqhDN5zU1VLZHSSKg3nWZsOVnvbrhc9UgRZrA0YHWvkC+Yd64s6fuagunKcUKDAlgYEv+
	 oThzwV2QEYVxmTzgaSF6P7CdX4/Irxa9+DaTG6AU9hKcsRwJ6kkItSXgCcxNAmnwmww==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797432993;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=AZcLlPhs0cs+6/BF6Y3Pq7XbyIvsdeMIAJPVYqebcpw=;
	b=ciEJeKcTVuVMNTw+ze51zZQYAfQ6sq2BV4H8QI1/0QqjH2w7AZN61fz+k9xm4Upi9S4y
	 /CsbuFffvdGHcfqm3ANJx/pH5D2b6oQXhE8B+s5pkBnTtyZE/FHYBQ2tsMzDqvwtqEHCe
	 3BByeLAk1UAbApy0WiitDO2Hwpa3DHuVTfzAtnszKUoWmvjBWtCSX7qirzfIPa5mLnJhS
	 swyxU37sJqBhOcjGoJCrLSwwYHlKOVNwaUlr0YoYxRRBxYSIzh9ba7yIYyBPMvrRXZx+M
	 6U7+UylzsZYMzqJaK2hiCnbE3ks0PBpHiaTeyUd18jLrjtBYiFZOmBc2Zm5be8dF+9w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U1xBlV9D;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797432993;
	bh=AZcLlPhs0cs+6/BF6Y3Pq7XbyIvsdeMIAJPVYqebcpw=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=qTGyANfxA0YHCtX0NSR1OHdiO/XD4cr+htZq1WHVs8kpwyn8pqvMYhtx1YbU7uHHv
	 p7Y/tg+MlhqBm8G8pdZ/Dd2UtaQtR47f/1EBveiMvUCD8QhgQjiqBVRpMET9BF2afn
	 WMgn4V35CFBau6rLy6BQWgK1866xi55RzuIf5efJwpVrSlMD/usnwOvPLzGGA75Sr6
	 WOUh8Ri0hrCn2wLwl/3XY4kKzWMsObU/+E0QFyJ5ywLTwXEoBWWB7W/JfCJmpuGOPb
	 lrEiyy0OkDq1AiB0ICHzXRcvJ4XLiPXOUWR+L3TgEZ07Rq2+wioGu9KtOtgGS5euVE
	 mScEURNZZEUzg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id BB0A082227;
	Wed, 16 Dec 2026 14:56:32 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 9F9C52FB
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 14:56:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 9393082260
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 14:56:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FPPQZGwQeK9w for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 14:56:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 591108224F
Authentication-Results: smtp1.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=mkorpershoek@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=U1xBlV9D
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 591108224F
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 14:56:29 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id A0A8B6283A;
 Wed, 16 Dec 2026 14:56:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DFDAA1F00936;
 Wed, 16 Dec 2026 14:56:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797432988;
 bh=AZcLlPhs0cs+6/BF6Y3Pq7XbyIvsdeMIAJPVYqebcpw=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=U1xBlV9DoxXAed+x2WHb6c0EVajGyrJIsEL0781+eDTc/w+jG8oU/bbE3rMhRJZeO
 74vtj3KGCAZdY4ruEb0gFUTdwEK4/xPGuGSL1e77Wv6jICqdEQ+DfFOZnnd2yEeroE
 +31wSqkwrFjCpmzKBs9su/YfHj2/ggqVH0kMc43P/E9fMxQ2SUWrI9XxFeeafZHicl
 kMSfb03vTXRpM6mAEW1pTCzmv1Dt7heFYcElv0RajbN/+7bxKuh+FZXxi1Hob5cbGr
 TwIC5NdYOlCQgDzX4EjVwb4xXPh3YtO2vkA2RYneYFE8U4Te2McDAw4u+FtPPmuofl
 OnlkATq3a/Jtg==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v6 5/7] fastboot: block: Add GPT/MBR partition table
 flashing support
From: Mattijs Korpershoek <mkorpershoek@kernel.org>
To: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Cc: Guillaume La Roque <glaroque@baylibre.com>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, u-boot@lists.u-boot-project.org, 
 Tanmay Kathpalia <tanmay.kathpalia@altera.com>, 
 Tom Rini <trini@konsulko.com>, Carlo Caione <ccaione@baylibre.com>, 
 Dmitrii Merkurev <dimorinny@google.com>, Peng Fan <peng.fan@nxp.com>, 
 Jaehoon Chung <jh80.chung@samsung.com>, 
 Julien Masson <jmasson@baylibre.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>, 
 Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>, 
 Simon Glass <sjg@chromium.org>, Sam Day <me@samcday.com>, 
 Francois Berder <fberder@outlook.fr>, 
 Vitor Sato Eschholz <vsatoes@baylibre.com>, 
 David Lechner <dlechner@baylibre.com>, Pengpeng Hou <pengpeng@iscas.ac.cn>
In-Reply-To: <20261216-fb_gpt-v6-5-d13d53e8806b@oss.qualcomm.com>
References: <20261216-fb_gpt-v6-0-d13d53e8806b@oss.qualcomm.com>
 <20261216-fb_gpt-v6-5-d13d53e8806b@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 15:56:11 +0100
Message-Id: <179743297179.2057328.1833185573451670513.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=5452;
 i=mkorpershoek@kernel.org; h=from:subject:message-id;
 bh=WUuJPpETfhznRZvbcmErQFnmjTNUe1foYzPFG2Sm9EA=;
 b=owEBbQGS/pANAwAKARkNHbRmThk1AcsmYgBrIqaS+BCHAqLRdI8mKlzBEgG4Ot2Q5Vgd+gPL8
 ATKud6Vi3+JATMEAAEKAB0WIQQu6UKnth9qvlMTrQAZDR20Zk4ZNQUCayKmkgAKCRAZDR20Zk4Z
 NbrUB/9kT3u54syuo82XYzD1CKUT7FT6UXizqgHysDbzHxvRsK8v3xOhJBw4bmLx9DVecnboUyV
 QM2NZ0OYgZjtEmjyFQDHh1tZ/FhKBlP+PsuwBroQl9grOABLvNgBwdYbcUV/+5wg38CGFa3WUg6
 gKB5qqig5TCampkJEgrufoS/37CmnaGRy4wvif/GpVzGqmszyApn39V04/O+1Nnc/VGZDRdHj9X
 N4HvFkLjJAgrfRyHs0NofyDruC6OEqgPaYzFxm48WcV9Nxdz4tKf6f/wxVBJEAAlevStae1t/Y/
 wNedvOgO7BtAPc65gfmYcscDIoPpcatLRKNvs3zLIyA+fHfR
X-Developer-Key: i=mkorpershoek@kernel.org; a=openpgp;
 fpr=8234A35B45C0D26B31C1A2DA570338B018144F28
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Balaji,

Thank you for the patch.

> Add support for flashing GPT and MBR partition tables to the
> fastboot block backend. This enables operations like "fastboot flash
> gpt gpt.img" and "fastboot flash mbr mbr.img" for block devices.
> 
> A device can be selected with "<dev>#gpt" or "<dev>#mbr", matching the
> "<dev>#<partname>" form used for partitions. The device is parsed by
> blk_get_device_by_str(). A missing device number, as in "#gpt",
> is rejected. Without a prefix, the default device is used.
> 
> Update Kconfig dependencies to allow FASTBOOT_GPT_NAME and
> FASTBOOT_MBR_NAME to work with both MMC and block backends.
> 
> Reviewed-by: Guillaume La Roque <glaroque@baylibre.com>
> Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
> ---

[...]

>  __weak lbaint_t fb_mmc_get_boot_offset(void)
>  {
>  	return 0;
> @@ -130,12 +137,8 @@ int fastboot_block_get_part_info(const char *part_name,
>  				 char *response)
>  {
>  	int ret;
> -	const char *interface = CONFIG_IS_ENABLED(FASTBOOT_FLASH_BLOCK,
> -						  (CONFIG_VAL(FASTBOOT_FLASH_BLOCK_INTERFACE_NAME)),
> -						  (NULL));
> -	const int device = CONFIG_IS_ENABLED(FASTBOOT_FLASH_BLOCK,
> -						     (CONFIG_VAL(FASTBOOT_FLASH_BLOCK_DEVICE_ID)),
> -						     (-1));
> +	const char *interface = FB_BLOCK_INTERFACE;
> +	const int device = FB_BLOCK_DEVICE;
>  
>  	if (!part_name || !strcmp(part_name, "")) {
>  		fastboot_fail("partition not given", response);
> @@ -168,6 +171,50 @@ int fastboot_block_get_part_info(const char *part_name,
>  	return ret;
>  }

> +int fastboot_block_get_table_dev(const char *interface, int default_dev,
> +				 const char *part_name, const char *table_name,
> +				 struct blk_desc **dev_desc, char *response)
> +{
> +	char dev_str[16];
> +	const char *sep;
> +	size_t len;

I think it's a bit confusing to use "len" == 0 means we are using the
default block device and "len > 0" means we use an explicit block device
hex number.

I have another proposal for this below.

> +
> +	if (!strcmp(part_name, table_name)) {
> +		len = 0;
> +	} else {
> +		sep = strchr(part_name, '#');
> +		if (!sep || strcmp(sep + 1, table_name))
> +			return 0;
> +		len = sep - part_name;
> +		if (!len || len >= sizeof(dev_str)) {
> +			fastboot_fail("invalid device", response);
> +			return -EINVAL;
> +		}
> +	}
> +
> +	if (!interface || !strcmp(interface, "")) {
> +		fastboot_fail("block interface isn't provided", response);
> +		return -EINVAL;
> +	}

Can we please first check if the interface is invalid?
This way, we exit early and do need to do the string parsing.

I see more something in the lines of:

int fastboot_block_get_table_dev(const char *interface, int default_dev,
                                 const char *part_name, const char *table_name,
                                 struct blk_desc **dev_desc, char *response)
{
        char dev_buf[16];
        const char *dev_str = NULL;
        const char *sep;
        size_t len;

        if (!interface || !*interface) {
                fastboot_fail("block interface isn't provided", response);
                return -EINVAL;
        }

        /*
         * The partition table is named "<table>" for the default device or
         * "<dev>#<table>" for an explicit one. Anything else is not a
         * table request, and the caller should try the name as a partition.
         */
        if (strcmp(part_name, table_name)) {
                sep = strchr(part_name, '#');
                if (!sep || strcmp(sep + 1, table_name))
                        return 0;

                len = sep - part_name;
                if (!len || len >= sizeof(dev_buf)) {
                        fastboot_fail("invalid device", response);
                        return -EINVAL;
                }

                strlcpy(dev_buf, part_name, len + 1);
                dev_str = dev_buf;
        }

        if (dev_str) {
                if (blk_get_device_by_str(interface, dev_str, dev_desc) < 0) {
                        fastboot_fail("no such device", response);
                        return -ENODEV;
                }
        } else {
                *dev_desc = blk_get_dev(interface, default_dev);
                if (!*dev_desc || (*dev_desc)->type == DEV_TYPE_UNKNOWN) {
                        fastboot_fail("no such device", response);
                        return -ENODEV;
                }
        }

        return 1;
}

What do you think about this?

> +
> +	if (!len) {
> +		*dev_desc = blk_get_dev(interface, default_dev);
> +		if (!*dev_desc || (*dev_desc)->type == DEV_TYPE_UNKNOWN) {
> +			fastboot_fail("no such device", response);
> +			return -ENODEV;
> +		}
> +		return 1;
> +	}
> +
> +	strlcpy(dev_str, part_name, len + 1);
> +	if (blk_get_device_by_str(interface, dev_str, dev_desc) < 0) {
> +		fastboot_fail("no such device", response);
> +		return -ENODEV;
> +	}
> +
> +	return 1;
> +}
> +
>  void fastboot_block_raw_erase_disk(struct blk_desc *dev_desc, const char *disk_name,
>  				   char *response)
>  {
> @@ -389,6 +436,29 @@ void fastboot_block_flash_write(const char *part_name, void *download_buffer,
>  {
>  	struct blk_desc *dev_desc;
>  	struct disk_partition part_info;
> +	int __maybe_unused ret;

[...]

-- 
Mattijs Korpershoek <mkorpershoek@kernel.org>
