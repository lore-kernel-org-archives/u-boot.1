Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E61B9606A32D
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 22:13:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=r5WhC1V9;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ph4ga0OQ
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A92A840557;
	Mon,  7 Dec 2026 22:13:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PhC5ZZXDt9JK; Mon,  7 Dec 2026 22:13:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org DAEB3405F1
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796681613;
	b=GlITTvKVgxRu+YuRIPTCKqUcTXCOXB7vZKCtoG4Ar0agzxJgKK70sujqAozzXxmWGnlh
	 QXxrcg6IAPAwIALVQViTuEvY4rjbdDTuEJeurVcKhWtUcQmXSYVpi2/37YndW3KBbdtap
	 JCkWr43Rffq7Sopke49SJaISbIFha3wPwWQDIQ5aC3nq7z36j58g9mWScrEGQvOQM5I0z
	 qYMbzrk2Kwsz5VSZQQIR3ynbthL6B3At3t737eGDk7wL9iU+ZHRNKrlLRoe+SsffYYAHT
	 S5Pax85VKYv4+uCr6xryv2qbrYYcUHSNXmyAO6y+WkuUFtqN8U8mG4jhjNGjAvjbGrw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796681613;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=ChbtJNmuUq56YbZ/a+pAuJHXZC0g3KSzKgssjCSIiDw=;
	b=Z8XWSV9kjFjjibt7t4N7OgcfLMZxIsi6Wwuoh75v6DpyII6GIGzioUzbpv7Vq7vyBPtf
	 mNEa9t2hgV0P+Mu/jQBnkh4rJWKEjLXoi4zW7rRp5TAeigZtwl5bQf0SGEv7RMZrgvdHd
	 W1W06FnVmOxMMZmbAuaDw/ehX14U36ESDhfnNZ8CBcme+EBMEGftspOvTOQ5fPt3isba1
	 iovx88UByEsHvKJUUpIW7RTrlC7yeVG3pDtQ+vjHcXZThgB1b5MSGtBc72xoTb0hj1AVB
	 UJdBD30s2B+pZ1uswtkicJAplcezCRY4RGSx8aackdPqOlG2jr66e4fPF14mM8N4ECA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796681613;
	bh=ChbtJNmuUq56YbZ/a+pAuJHXZC0g3KSzKgssjCSIiDw=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=r5WhC1V9WWIRXHhZr4845+kjLCh9JrFx4bTIGJQyYM0iHFS6SwiAaxunMiP1d5z69
	 /m3EpyvnLUg63oqL3VSZGw9vorm96dU27BgSZV9DiS/x8XV66LfRBy+kraiS7yjN5/
	 /94VekRJOKEBIzmggtrukyousdwLV6KZpmtwAoToywa+bWe7Ej2ROpPt06mguguQ46
	 X68tmJ/TQH0aVBcRM9rd5OdKa0vadCO6HOEPQsAL8BrCiz1P4g+aFX8y5m6kg3FUAA
	 rZwTlAY/T5jePaxXMY/gmUSq30M4q8CvdbyM61KpXTrarlI6qINLOfPfb1i/yVbjxW
	 9ljMRiub+5qPA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id DAEB3405F1;
	Mon,  7 Dec 2026 22:13:32 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 2C73D36A
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 22:13:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 246BD60648
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 22:13:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BM_pD1UfpKpS for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 22:13:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 62CD060609
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::331"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::331; helo=mail-ot1-x331.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=ph4ga0OQ
Received: from mail-ot1-x331.google.com (mail-ot1-x331.google.com
 [IPv6:2607:f8b0:4864:20::331])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 62CD060609
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 22:13:29 +0000 (UTC)
Received: by mail-ot1-x331.google.com with SMTP id
 46e09a7af769-862b76e3c8cso117765a34.1
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 14:13:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796681609; x=1797286409;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=ChbtJNmuUq56YbZ/a+pAuJHXZC0g3KSzKgssjCSIiDw=;
 b=ph4ga0OQt5NfaBQb/rRS3ace/9qdzlqbSpwjO08nG1ovDB5e29KORazYcrdVvC9pvQ
 dzl93LKJmHoYybu5RVkCJmk3XFwiKvNScd69/DLXNj9loVxzdMc/FHw0kkzzZPIwu4Vg
 p2jb70+5jh+IqFFs/Niup39Lpl8uC1pXz5Jx5ls1UhdzEhEpqUEeBXuHORDJQ06Cp5Gu
 DmAgJvA2er8MCTEhB+uEndoQc/UYOzldgK4o8XF4vcRIwtO76mNYWYkHoJmZh31tWd9p
 wJiCPLvvPuXA5n42f9BoMRh66F9fQkiD8HIGAH8SeirDYpaAEtV44S20SiUW/H4hwqMF
 nKNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796681609; x=1797286409;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ChbtJNmuUq56YbZ/a+pAuJHXZC0g3KSzKgssjCSIiDw=;
 b=1AV0nAUhLKNOqOXzh2x5ei09y+SyNjH7VKZx+z1ymo3rdd/DRx+JL5ubdj0pwB7uBs
 8wC2kbJZwoaNO16I7cl6XXoZvsoV/+qqVD+OyABhf78QvEnTus/DijzJntvpFX4AJjS+
 ZktO0pQMyk61gR1DSd/trmSy/59La1dQKwCG/F4l3dtw50XXs9AprJQ0jRsAgpaWCMes
 7UKaNujYWcG725URir3ChB9xtE7AkkdFkDOF+NPUkv4JYWTpR6liHGFjNlljlxGyrPWq
 No1sw02AMjJ0mHThA9SDPKDtFaXcBD1gWd409AHKmERUnhS+Aa3uU+SncT2VZCMUe9ea
 BfnA==
X-Forwarded-Encrypted: i=1;
 AL+hErFSYD/ZTMCTsWkw7Ql2LPQiwsvbblLwgFynpelJdhUdMCT9okOp2IjQOaHpF/Uf2HU4KU+KDUs=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z/QzimE88+W2vZNV9yEdtfUX/FHVFDKsj437N+uOVBAsYSYoEXh
 ZcWBdYTz6UiKLZbBLdhnlU0+IDVCwbdP7R4Ujiofb1K7QodLTwnvM9LWiIUI1QkXcEA=
X-Gm-Gg: AZFdTZe/uz6JBBMfuBTTCVWTwLqDrN285eTNp8FGJZPLhuSoMlpncLWyFfzSg477/BT
 Y3/eIOBApWPQ5Qw9p3+0TiMhapYnU1hQDuH7x64JFYcIQeLdaNPZpYv0sVn9w3+LQyJrgRVEAVR
 MK7h6KcTtqgpaGIqbsehl2kwzbx3MXX8C6JZ5QFgQ42gR7T1Vm2m7epW0DRwbiqm40GUzNDUmLo
 J3HxSyfrgUmG46l9sFyKzw1cNp6afrU4oIV0Q4R+Vykm+XJrus+qIqWNVvH6WtrpLXYWGwzG1Xg
 DUSUcmisZPUBXYGN5v1Gm6bRI8vd/VKYj97rjRnfqlOFP332QPBQySt/KZu8VZb/Kn+hSCcvmrh
 pEWU3eRrZZWmqDhpfTlvzPFtHEloTM2F7FOIFtnsaZMTcFiPMd8MtdGFyWrAdklCklQe4hfAh01
 Q1f8HK4wcX5FkMPECWkw8MtCzs44I98yrVZcR5sF8c5nHmJIum3zPIKZrFpngOwMua3yRPyEBAr
 uP5Eu7OYQA/75ZhmqfDI3/HVWPFZgMeyZRMMEDWIsUPZZPH3Zz2qg2liy98T8+1mA4OUCluoAMB
 MLu/BpGnk/h2NKnoV74xPc48IqZgUZgKkHDCJYKmbZR6zbUzKSm5VnyWegQEDnMP6l+8cAe3Oye
 PMGDv9aRR3YI5c9GHKKeYPYY=
X-Received: by 2002:a05:6830:4414:b0:862:b15e:243a with SMTP id
 46e09a7af769-863f89c3491mr11061699a34.17.1796681608863; 
 Mon, 07 Dec 2026 14:13:28 -0800 (PST)
Received: from ?IPV6:2600:8803:e7e4:500:976e:cf51:d4bd:f446?
 ([2600:8803:e7e4:500:976e:cf51:d4bd:f446])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-863f83316c2sm12111028a34.20.2026.12.07.14.13.27
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 07 Dec 2026 14:13:28 -0800 (PST)
Message-ID: <4c3692b0-e21f-4463-be99-9e1c7025671f@baylibre.com>
Date: Mon, 7 Dec 2026 16:13:26 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 6/6] spl: ufs: add partition-based U-Boot loading
 support
To: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>,
 u-boot@lists.u-boot-project.org, Simon Glass <sjg@chromium.org>,
 Sumit Garg <sumit.garg@kernel.org>, u-boot-qcom@groups.io
Cc: Tom Rini <trini@konsulko.com>, Neil Armstrong
 <neil.armstrong@linaro.org>, Bhupesh Sharma <bhupesh.linux@gmail.com>,
 Neha Malcom Francis <n-francis@ti.com>, Johan Jonker <jbx6244@gmail.com>,
 Casey Connolly <casey.connolly@linaro.org>,
 Carlo Caione <ccaione@baylibre.com>, Anshul Dalal <anshuld@ti.com>,
 Petr Hodina <petr.hodina@protonmail.com>,
 Michael Srba <Michael.Srba@seznam.cz>, Jonas Karlman <jonas@kwiboo.se>,
 Quentin Schulz <u-boot@0leil.net>, Kever Yang <kever.yang@rock-chips.com>,
 Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
 Heinrich Schuchardt <xypron.glpk@gmx.de>,
 Alexey Charkov <alchark@flipper.net>, Peng Fan <peng.fan@nxp.com>,
 Daniel Golle <daniel@makrotopia.org>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Martin Herren <sputnik@on-the-web.ch>, Julien Masson <jmasson@baylibre.com>,
 =?UTF-8?Q?J=C3=B6rg_Sommer?= <joerg@jo-so.de>,
 Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>,
 Bastien Curutchet <bastien.curutchet@bootlin.com>,
 Denis Mukhin <dmukhin@ford.com>,
 Mattijs Korpershoek <mkorpershoek@kernel.org>
References: <20261205-spl_ufs-v5-0-307188d68995@oss.qualcomm.com>
 <20261205-spl_ufs-v5-6-307188d68995@oss.qualcomm.com>
Content-Language: en-US
From: David Lechner <dlechner@baylibre.com>
In-Reply-To: <20261205-spl_ufs-v5-6-307188d68995@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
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
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/5/26 5:30 AM, Balaji Selvanathan wrote:
> Refactor spl_ufs.c to load U-Boot either from a raw sector offset or
> from a named or numbered partition, depending on the
> SPL_UFS_RAW_U_BOOT_USE_SECTOR/SPL_UFS_RAW_U_BOOT_USE_PARTITION choice.
> 

...

> +/* Find and load from partition */
> +#ifdef CONFIG_SPL_UFS_RAW_U_BOOT_USE_PARTITION
> +static int ufs_load_image_raw_partition(struct spl_image_info *spl_image,
> +					struct spl_boot_device *bootdev,
> +					struct blk_desc *bd)
> +{
> +	struct disk_partition part_info;
> +	int ret = -ENOENT;
> +
> +	/* Try partition name first if configured */
> +#ifdef CONFIG_SPL_UFS_RAW_U_BOOT_PARTITION_NAME

Kconfig always defines string options, so this is always defined (dead code).
Most compilers should fold strlen() into a constant here anyway, so we should
be able to just drop the line above.

> +	if (strlen(CONFIG_SPL_UFS_RAW_U_BOOT_PARTITION_NAME) > 0) {
> +		debug("spl: ufs: trying partition name '%s'\n",
> +		      CONFIG_SPL_UFS_RAW_U_BOOT_PARTITION_NAME);
> +		ret = part_get_info_by_name(bd,
> +					    CONFIG_SPL_UFS_RAW_U_BOOT_PARTITION_NAME,
> +					    &part_info);
> +		if (ret >= 0)
> +			debug("spl: ufs: found partition '%s' at 0x%lx\n",
> +			      CONFIG_SPL_UFS_RAW_U_BOOT_PARTITION_NAME,
> +			      (ulong)part_info.start);
> +		else
> +			debug("spl: ufs: partition name not found: %d\n", ret);
> +	}
> +#endif
> +
> +	/* Fall back to partition number if name lookup failed */

Why? It doesn't seem safe to assume the default

CONFIG_SPL_UFS_RAW_U_BOOT_PARTITION_NUM=1

is the correct partition.

Would it be better to just fail if the name is not found? On other similar
code I've looked at recently, it seems like only either name or number is
allowed, not both.

> +	if (ret < 0) {
> +		debug("spl: ufs: trying partition number %d\n",
> +		      CONFIG_SPL_UFS_RAW_U_BOOT_PARTITION_NUM);
> +		ret = part_get_info(bd, CONFIG_SPL_UFS_RAW_U_BOOT_PARTITION_NUM,
> +				    &part_info);
> +		if (ret >= 0)
> +			debug("spl: ufs: found partition %d at 0x%lx\n",
> +			      CONFIG_SPL_UFS_RAW_U_BOOT_PARTITION_NUM,
> +			      (ulong)part_info.start);
> +		else
> +			debug("spl: ufs: partition number not found: %d\n", ret);
> +	}
> +
> +	if (ret >= 0)
> +		return ufs_load_image_raw_sector(spl_image, bootdev, bd,
> +						 part_info.start);
> +
> +	puts("spl: ufs: partition error\n");
> +	return ret;
> +}
> +#endif /* CONFIG_SPL_UFS_RAW_U_BOOT_USE_PARTITION */
> +
