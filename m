Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC69D606A33C
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 07:47:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=jBEV92Eg;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mush0kyE
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9F7BF60B36;
	Thu, 17 Dec 2026 07:47:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2tAYYaA1Zjyk; Thu, 17 Dec 2026 07:47:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B8E6160B3C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797493657;
	b=qgArTpQP9zK380dwURPiZ01jqJSDuvDoCIud1YDcUYCcN41J3FGG1IjrMNAVOWMLH2Uj
	 GLRgyQ5LGbKrInh7WpbfKeVfIYAkOnj0on0A1hQBXM8Isq6hG0B4q3IEim2zoy/c8YZiB
	 xmcx8w+avjcU/l7Dt5eNDX4xMTJwy5vrGKU2iYwvRg3hyjHPRdgDrGZuHAr9N0v1ujsBv
	 72UWxzCToRC0TFZGMYPNVZ/cBX/68jQ5EmdaVEkCNF/8dWeiR6oBRbPAyuMFZ69yBKvtn
	 Gp/lGBL4kEPyplIZ0SsiBIVHAkOganJxTJU1nQQ3bpyqD41xOjk9cjmGIUbbreYLAcQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797493657;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=RkNWQ5Fcdu3QKszMOw612mJgvbE+xkdJZBQA+JW+rmA=;
	b=h8U/iWUOs6eyMr/GXrHpiZZXQnOSVfBeVLh6FCVyYSPZ+UN16wUXEsj+SljIaguVYv2y
	 TmYBYKqm8MF95FlYHWnSu7Om3DzuII46cFzU5vbp9KJXX+i7pnrozSMxXWLsOuYa6mKRj
	 wn9FkmuBFjfqj8AWObN1yDVxmH7+J3FMzi9tWe0NQpOOPgH40WDYULmyVyv7oCH/R1GWs
	 aiSrp5gR5a0ScAM6ylc6UJZR+JHkSaWuVxuhot+5X/YiV5bE/lZutG3dgz6qjgfrKurG9
	 mCoLSRIqQAqGsFwl00EmKqV1/Yv73+RhyR1jtKDMrQvTKMCgs/IgXS94QLgojDAjlNA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797493657;
	bh=RkNWQ5Fcdu3QKszMOw612mJgvbE+xkdJZBQA+JW+rmA=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=jBEV92EgcuH0hHDoijXys81o+Xpd3Wrw42+4Sl60QKJRlQEbKwHucMvC8nwjos5gd
	 5JB9QnmpLwJ+5xg8MIW8h7rfAlMRH8l5vEMoWdJQLT5zz8oDEUq6tXrrIl0ZS1ecPv
	 WbaJ+1ecQgXnBnDLPYqRdRtv3dVFH10VwpbYfZKy//WD6Vr9HhI3Su2oR/mDBkTaEv
	 to/DOLPnAHCTc+c44LGHom/mOlPYX5R9bKS7BHd8qb0X+wqPJ7D0Wg2rG9wQpXI7ue
	 OTO0be8Es16DNWXamMFej7g0vwm2uU0aoKvoajBHTmfn6rd45ls2PJxOABUTH6tKFn
	 kdVUaLEceR5LQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B8E6160B3C;
	Thu, 17 Dec 2026 07:47:37 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id D526525C
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 07:47:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id BAFB581066
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 07:47:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aual8fM3YU6Q for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 07:47:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D059080F74
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=sumit.garg@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=mush0kyE
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp1.osuosl.org (Postfix) with ESMTPS id D059080F74
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 07:47:35 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 5283260CD0;
 Thu, 17 Dec 2026 07:47:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 222911F00936;
 Thu, 17 Dec 2026 07:47:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797493653;
 bh=RkNWQ5Fcdu3QKszMOw612mJgvbE+xkdJZBQA+JW+rmA=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=mush0kyEGouhnp/OJl3rDTYnsDf3tV+sYzoMwrAeDnz6sOz383zg45Ps8gu1ga2W3
 MfYjKjS6uiyrtYz7S6epeFWPBoaCID1v/oha/08YtBrlDOk7KlLJ8+GdQbug1HfVKD
 i+ZIYWLeopXZJTrNNy5+CYpn3F2xd+U5QShYVHgmvR8s3JEsg0W0ReLHvTWZaJ0nvW
 +Y8FV/SwPV0mb3MeUzHdj1cWrcjwObR7/mTvsk4DaZ6iCj5lh7yAQ7KJt89WawBJnf
 JPyp2tP+y7fIKEGy1ify/n5zLzkEi20fR+C0rhb0ocgwaVEk+lhr/Ffm9DPz7P3eoW
 jLOIYa2+WljUg==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2] misc: qcom_geni: load the QUP firmware when a SE is
 probed early
From: Sumit Garg <sumit.garg@kernel.org>
To: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Cc: Sumit Garg <sumit.garg@kernel.org>, 
 Casey Connolly <casey.connolly@linaro.org>, u-boot-qcom@groups.io, 
 u-boot@lists.u-boot-project.org, Neil Armstrong <neil.armstrong@linaro.org>, 
 Tom Rini <trini@konsulko.com>, 
 Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>, 
 Simon Glass <sjg@chromium.org>
In-Reply-To: <20261202-qcom-geni-lazy-fw-v2-1-76e6359fbb76@oss.qualcomm.com>
References: <20261202-qcom-geni-lazy-fw-v2-1-76e6359fbb76@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 13:17:26 +0530
Message-Id: <179749364677.26825.18046273956107363119.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5496;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=kTFrS8WbzfRvwVWII5XaB/o/FXOoK9N4D2npHyAiz0U=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKVJ09UecLFyJ4qLtXE+GpRcq/ngRi34PfxX1697J7O9
 +Sv1tHcjlIWBjEuBlkxRZbUr9+mbRP6VxtqdYIHZg4rE8gQBi5OAZiIwTmGfwrBW4t2/P6Q9iN/
 zpFvTXvNv8RN4NT/l5V8cUfozoA9QT2MDHOiwhOL9NM/PGC8W/Eo1P+u8ORXd4v2vrB9oqj97uP
 Bj/wA
X-Developer-Key: i=sumit.garg@oss.qualcomm.com; a=openpgp;
 fpr=65F5F696B612FE7D553AC80CD41AA3794DEB3C9C
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> qcom_geni_fw_initialise() reads the QUP firmware from storage at
> EVT_LAST_STAGE_INIT and sets it as the private data of each GENI
> wrapper. A SE probed before that, (for example initr_net does an
> I2C probe to read MAC address from EEPROM via I2C), finds no firmware
> and qcom_geni_load_firmware() dereferences the NULL pointer.
> 
> Move the partition read into qcom_geni_get_fw(). It reads the
> partition on the first call and returns the same buffer on later
> calls. Call it from qcom_geni_load_firmware() when the wrapper has no
> firmware yet, so a SE probed early loads the firmware itself.
> 
> Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
>
> diff --git a/drivers/misc/qcom_geni.c b/drivers/misc/qcom_geni.c
> index f3133f85885..896bbef5eba 100644
> --- a/drivers/misc/qcom_geni.c
> +++ b/drivers/misc/qcom_geni.c
> @@ -39,6 +39,7 @@ struct geni_se_plat {
>  };
>  
>  static int qcom_geni_fw_initialise(void);
> +static int qcom_geni_get_fw(struct geni_se_plat *plat, void **fwp);
>  
>  /**
>   * geni_enable_interrupts() Enable interrupts.
> @@ -419,6 +420,14 @@ int qcom_geni_load_firmware(phys_addr_t qup_base,
>  
>  	/* The firmware blob is the private data of the GENI wrapper (parent) */
>  	fw = dev_get_priv(dev->parent);
> +	if (!fw) {
> +		ret = qcom_geni_get_fw(dev_get_plat(dev->parent), &fw);
> +		if (ret) {
> +			dev_err(dev, "QUP firmware not available\n");
> +			return ret;
> +		}
> +		dev_set_priv(dev->parent, fw);
> +	}
>  
>  	if (IS_ELF(*(Elf32_Ehdr *)fw)) {
>  		ret = read_elf(&rsc, fw, &hdr);
> @@ -478,24 +487,59 @@ static int geni_se_of_to_plat(struct udevice *dev)
>  
>  #define QUPFW_PART_TYPE_GUID "21d1219f-2ed1-4ab4-930a-41a16ae75f7f"
>  
> +/*
> + * Return true if @dev sits behind a GENI SE that has no firmware yet.
> + * Probing it probes that SE, which may be the very SE that is waiting for this firmware.
> + */
> +static bool is_behind_unloaded_geni_se(struct udevice *dev)
> +{
> +	struct udevice *se;
> +	fdt_addr_t base;
> +	u32 proto;
> +
> +	for (se = dev->parent; se && se->parent; se = se->parent) {
> +		if (se->parent->driver != DM_DRIVER_GET(geni_se_qup))
> +			continue;
> +
> +		base = dev_read_addr(se);
> +		if (base == FDT_ADDR_T_NONE)
> +			return true;
> +
> +		proto = readl(base + GENI_FW_REVISION_RO);
> +		proto &= FW_REV_PROTOCOL_MSK;
> +		proto >>= FW_REV_PROTOCOL_SHFT;
> +
> +		return proto == GENI_SE_INVALID_PROTO;
> +	}
> +
> +	return false;
> +}
> +
>  static int find_qupfw_part(struct udevice **blk_dev, struct disk_partition *part_info)
>  {
>  	struct blk_desc *desc;
> +	struct udevice *dev;
> +	struct uclass *uc;
>  	int ret, partnum;
>  
> -	uclass_foreach_dev_probe(UCLASS_BLK, *blk_dev) {
> -		if (device_get_uclass_id(*blk_dev) != UCLASS_BLK)
> +	uclass_id_foreach_dev(UCLASS_BLK, dev, uc) {
> +		if (is_behind_unloaded_geni_se(dev))
>  			continue;
>  
> -		desc = dev_get_uclass_plat(*blk_dev);
> +		if (device_probe(dev))
> +			continue;
> +
> +		desc = dev_get_uclass_plat(dev);
>  		if (!desc || desc->part_type == PART_TYPE_UNKNOWN)
>  			continue;
>  		for (partnum = 1;; partnum++) {
>  			ret = part_get_info(desc, partnum, part_info);
>  			if (ret)
>  				break;
> -			if (!strcmp(part_info->type_guid, QUPFW_PART_TYPE_GUID))
> +			if (!strcmp(part_info->type_guid, QUPFW_PART_TYPE_GUID)) {
> +				*blk_dev = dev;
>  				return 0;
> +			}
>  		}
>  	}
>  
> @@ -545,45 +589,32 @@ static int probe_children_load_firmware(struct udevice *dev)
>  
>  #define MAX_FW_BUF_SIZE (128 * 1024)
>  
> +static void *qup_fw_buf;
> +
>  /*
> - * Load firmware for QCOM GENI peripherals from the dedicated partition on storage and bind/probe
> - * all the peripheral devices that need firmware to be loaded.
> + * Get the firmware for the GENI SEs. It is read from the dedicated partition on storage on the
> + * first call and the same buffer is returned to all GENI SE wrappers after that.
>   */
> -static int qcom_geni_fw_initialise(void)
> +static int qcom_geni_get_fw(struct geni_se_plat *plat, void **fwp)
>  {
> -	debug("Loading firmware for QCOM GENI SE\n");
> -	struct udevice *geni_wrapper, *blk_dev;
> +	struct udevice *blk_dev;
>  	struct disk_partition part_info;
> -	int ret;
>  	void *fw_buf;
> -	size_t fw_size = MAX_FW_BUF_SIZE;
> -	struct geni_se_plat *plat;
> +	size_t fw_size;
> +	int ret;
>  
> -	/* Find the first GENI SE wrapper that needs fw loading */
> -	for (uclass_first_device(UCLASS_MISC, &geni_wrapper);
> -	     geni_wrapper;
> -	     uclass_next_device(&geni_wrapper)) {
> -		if (device_get_uclass_id(geni_wrapper) == UCLASS_MISC &&
> -		    !strcmp(geni_wrapper->driver->name, "geni-se-qup")) {
> -			plat = dev_get_plat(geni_wrapper);
> -			if (plat->need_firmware_load)
> -				break;
> -		}
> -	}
> -	if (!geni_wrapper) {
> -		pr_err("GENI SE wrapper not found\n");
> -		return 0;
> -	}
> +	if (qup_fw_buf)
> +		goto done;
>  
>  	if (plat->is_mini_core) {
> -		fw_buf = qup_mini_cores;
> -		goto mini_core;
> +		qup_fw_buf = qup_mini_cores;

This caches the mini-core firmware in the same global buffer used for every wrapper.
So on SoCs with mixed mini-core and regular QUP wrappers, whichever wrapper loads first
decides which firmware all the others get, no? The mini-core case shouldn't rather be
cached at all.

-Sumit

-- 
Sumit Garg <sumit.garg@oss.qualcomm.com>
