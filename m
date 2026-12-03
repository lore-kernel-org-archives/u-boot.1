Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9E31606A32C
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 08:21:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=FZXZ7ccJ;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=N9Kadzot
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 911DB866B0;
	Thu,  3 Dec 2026 08:21:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id m7VuuYH8nIYl; Thu,  3 Dec 2026 08:21:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B6AD1866E6
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796286087;
	b=kENER9Yws4pbaG6M7KZrdAtU64t36jrcP/yUuBCRo8OpOlKB8x544xzeZEm8qP3sdQLs
	 yvF5Qdqb763dVfgcvy/lbHw7LZh49r15VL0hUACv13WzNvWP4wvI6JHJnFlBHJ6QV6ioD
	 efdJ6E3Wa19306f7zMmfFTH/ZtaTqsExTU0fc5sU38tVnMiKr9GR4prhibyvDsNB0O0CQ
	 0jPb4rC1vPSeiCV/vuexia4DnUgz0A7FTtfBSOp21xtnOpzvH6Gp1iSq9qjKdZH6TSw/A
	 jFinREjBxawatuGGgWg2xKCo8/k9aMTQ9EnbeVC6IC+AqG2/2pg2s4l03VS7hFfl84A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796286087;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:From:
	 Subject:To:Cc:References:Content-Language:Autocrypt:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=zEWQSTgKtXPTpXyFlOw3IqQwqd9jo1rz4xuTsBb91do=;
	b=DeuST27iQbu4T6Wf/SqIb1FNWuxGq+BTud7D0eyWLzaJORLAzd7rbuAKDA5ZtkLikF8L
	 1A2KDH3VeXMgopUxTSGwdOqdetFEdSq5lOQSb7EqbvJXfay60nyi8QN+MMwscBykKt41F
	 cko7txpZyYDqLlqPuUdliP+mvldYQ3E0m/STj29kw7zULyQYVWtYGOHVd8g77fJTWLn+L
	 LyRIMPckCgIkjSEgNw2EFG8ZxsW3t3a3QP9l0cIe1mfQXWYnnmP85hUFDBCfN7JqmkyZW
	 wL0khVYer5eDLmp8ZKm2nxfc94RsxEg+O4tbcScwF1NtWv6Cuo/hcM9tzna5CXdRjlw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796286087;
	bh=zEWQSTgKtXPTpXyFlOw3IqQwqd9jo1rz4xuTsBb91do=;
	h=Date:From:Subject:To:Cc:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=FZXZ7ccJ7AfN20hZb1dQ4i35QoKC0o9BtyStpQetR5oyD5+Y2HiX4xex7bNc5HR2N
	 NwNNXkH4DuRVJWtvdNOo1tNWI1Y/RkUpXsQ8oiJpzDTLILWM8pcontbHZOSEut/Nrc
	 MrQNo+b99Os1fRGeCcZIBs1xgXBbzFzl+02835pDKV1/2hGMKlIJxFz+h2UBc8StHj
	 LelqYsG16fLQNuyL7Y9+GnrOVdZ46jgxGwvWl5tUbOvwm3j4+3MqzVYk/3BIr2jSR9
	 608bZUtpzncM/cg0Bbgn4Cccc/2+u5GLDtePRsgvKnqUN8AtdwS2QZMh7BysQf5FaT
	 JFyTlGCUgcteA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B6AD1866E6;
	Thu,  3 Dec 2026 08:21:27 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id E1C013DB
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 08:21:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id D2F69403FA
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 08:21:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2MVUeIoGRql0 for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 08:21:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org A74124039D
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32c; helo=mail-wm1-x32c.google.com;
 envelope-from=neil.armstrong@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=N9Kadzot
Received: from mail-wm1-x32c.google.com (mail-wm1-x32c.google.com
 [IPv6:2a00:1450:4864:20::32c])
 by smtp2.osuosl.org (Postfix) with ESMTPS id A74124039D
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 08:21:23 +0000 (UTC)
Received: by mail-wm1-x32c.google.com with SMTP id
 5b1f17b1804b1-4bb6adaf0f1so115877145e9.0
 for <u-boot@lists.u-boot-project.org>; Thu, 03 Dec 2026 00:21:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796286082; x=1796890882;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=zEWQSTgKtXPTpXyFlOw3IqQwqd9jo1rz4xuTsBb91do=;
 b=N9KadzotQpH6vBthDYEHb0wKl+A4Fqwf3Q670tYmk+fwDmppkKzXFiZY0kK1Ytet4L
 0eszvpLeAAIg6nXA2K7gZ7I5k109vkddkV7i9ny6bFh5X0DOIRz1iBpcY2edAsQOtlk/
 xT+nrbQedHa3H09l2JKxScYUQShG4F8gscl5rW8BLw+c8xXqyQno24cIbZPwaEcaxcbv
 lmtMwBSQKaNsCJ7BzK8hkV9pjWx975tDaDROZfTv95pawUChAAGcpW054So9CxUxyGre
 +eoXkqWH4HnPawaFoHI9nfMjED6B3oXe7Fu9zZ+mUxUTbGm3fe/HFrj6PoPFws4p+V33
 vCMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796286082; x=1796890882;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=zEWQSTgKtXPTpXyFlOw3IqQwqd9jo1rz4xuTsBb91do=;
 b=tgV92IDWIY/y6nVTWQJfNoiNVWGenQJr+Y20RNsp+GeqT7bqpvSxnFvJeoxDfENvBF
 oOg1UtQdYuI/bsIoumX5mnNabJjSWnaUhkdxkFeCvFCeNOvEeFzAvPrPGP5dLo5LmgCD
 USVEx+kDgzx+U3mrH9czRNlJp1TlilDJdvDBrmOO3VE+ODjDlKHrMhTTNczZpLkNa2pN
 mfhQbIDw5oElUbEd80KAIoDLqavBUi7LT8fcivy1FcShpkdepYZAXklh1SKC1F+g04EJ
 5X72PohwPT+aDQjxtRDeMc8rHuz6YCtseIzE7O7CwcZfgpUFLtPxTziSdRt0NWEDXM3/
 VXDw==
X-Gm-Message-State: APuU4Z+3Um085ZQ9oKZ28GjPH7KdPEQUSnlPuhCGZOVUaiIkwTA3bQj4
 +evjcxLAezRCpVbsAqfOAytJadhM1wHwGlOoYXqHEObPkFVRST+JfLTh7ffMjTAudzk=
X-Gm-Gg: AZFdTZeSd0PDjM/EwcuP5bA9T6XgroG64O09PNkoyTMACtp6CXHceo5d3bCeVDDBY/N
 UnzmmjdqsLL0vHjn9uSD7DkQp52PxWEb1ROhcqq7B4TFA02nwlZ+WWkSYpXAG0FASWC89ra+T+5
 8qGnOxaMdYD4PfNZySpfCbtyjoOy9FulpyycJai/UlF5GSsixvOm0sWrpcKAC2/oVrcjvy6bxuM
 X46VJgdsO2TcFYpPdi9hfIah5R0W1EemBwO6uoSk/RzpzQTU+t3y+ESuxRCr3yrOFLMlMevtQDN
 CYMF2PxJfbyW5leZ9dCHGQDITpU1dXASmO4VZeQU7jNw9lMozNZzZMHOPZEqiM4J/9KHpUa+GkE
 pddD4tgYSohxJ5NoXUMf3xLw2dz6lGEhFHaA5dNnD+DOAlb4sG5m8AX7ENqLlXzK2KxxZax0aOr
 hLLfZKUaj4GMfSbWkUYpN1sT3jfxLS5ypu4FJnM/Lklz70djH7RO2cXWF+MTkO4M16Jc/H9bGmw
 CCpp4Y+JIZfuSEUqYRygzYHAa43N2A2Nhvhl/0STO38l/fTZ/H/ZcvRygJOn0CfPxuCKcXlUjHz
 s28UUrkN7K1vVA9fMHTvEH21B6q3gFYmtPMbbr7aqaU3hyEIXED85BPRlfgGLSDSvNv3Oi9AWDx
 lvNOuNkI=
X-Received: by 2002:a05:600c:4f10:b0:4a1:88de:9e8b with SMTP id
 5b1f17b1804b1-4bb88807909mr941617665e9.5.1796286082039; 
 Thu, 03 Dec 2026 00:21:22 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b?
 ([2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe00792c9sm56827815e9.3.2026.12.03.00.21.21
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 03 Dec 2026 00:21:21 -0800 (PST)
Message-ID: <70998f93-94d5-4def-bee9-f782c2b192bc@linaro.org>
Date: Thu, 3 Dec 2026 09:21:21 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH] ufs: service the watchdog while waiting for a command
To: David Lechner <dlechner@baylibre.com>,
 Bhupesh Sharma <bhupesh.linux@gmail.com>,
 Neha Malcom Francis <n-francis@ti.com>, Tom Rini <trini@konsulko.com>
Cc: u-boot@lists.u-boot-project.org
References: <20261202-ufs-watchdog-v1-1-05437511f23e@baylibre.com>
Content-Language: en-US, fr
Autocrypt: addr=neil.armstrong@linaro.org; keydata=
 xsBNBE1ZBs8BCAD78xVLsXPwV/2qQx2FaO/7mhWL0Qodw8UcQJnkrWmgTFRobtTWxuRx8WWP
 GTjuhvbleoQ5Cxjr+v+1ARGCH46MxFP5DwauzPekwJUD5QKZlaw/bURTLmS2id5wWi3lqVH4
 BVF2WzvGyyeV1o4RTCYDnZ9VLLylJ9bneEaIs/7cjCEbipGGFlfIML3sfqnIvMAxIMZrvcl9
 qPV2k+KQ7q+aXavU5W+yLNn7QtXUB530Zlk/d2ETgzQ5FLYYnUDAaRl+8JUTjc0CNOTpCeik
 80TZcE6f8M76Xa6yU8VcNko94Ck7iB4vj70q76P/J7kt98hklrr85/3NU3oti3nrIHmHABEB
 AAHNKk5laWwgQXJtc3Ryb25nIDxuZWlsLmFybXN0cm9uZ0BsaW5hcm8ub3JnPsLAkQQTAQoA
 OwIbIwULCQgHAwUVCgkICwUWAgMBAAIeAQIXgBYhBInsPQWERiF0UPIoSBaat7Gkz/iuBQJk
 Q5wSAhkBAAoJEBaat7Gkz/iuyhMIANiD94qDtUTJRfEW6GwXmtKWwl/mvqQtaTtZID2dos04
 YqBbshiJbejgVJjy+HODcNUIKBB3PSLaln4ltdsV73SBcwUNdzebfKspAQunCM22Mn6FBIxQ
 GizsMLcP/0FX4en9NaKGfK6ZdKK6kN1GR9YffMJd2P08EO8mHowmSRe/ExAODhAs9W7XXExw
 UNCY4pVJyRPpEhv373vvff60bHxc1k/FF9WaPscMt7hlkbFLUs85kHtQAmr8pV5Hy9ezsSRa
 GzJmiVclkPc2BY592IGBXRDQ38urXeM4nfhhvqA50b/nAEXc6FzqgXqDkEIwR66/Gbp0t3+r
 yQzpKRyQif3OwE0ETVkGzwEIALyKDN/OGURaHBVzwjgYq+ZtifvekdrSNl8TIDH8g1xicBYp
 QTbPn6bbSZbdvfeQPNCcD4/EhXZuhQXMcoJsQQQnO4vwVULmPGgtGf8PVc7dxKOeta+qUh6+
 SRh3vIcAUFHDT3f/Zdspz+e2E0hPV2hiSvICLk11qO6cyJE13zeNFoeY3ggrKY+IzbFomIZY
 4yG6xI99NIPEVE9lNBXBKIlewIyVlkOaYvJWSV+p5gdJXOvScNN1epm5YHmf9aE2ZjnqZGoM
 Mtsyw18YoX9BqMFInxqYQQ3j/HpVgTSvmo5ea5qQDDUaCsaTf8UeDcwYOtgI8iL4oHcsGtUX
 oUk33HEAEQEAAcLAXwQYAQIACQUCTVkGzwIbDAAKCRAWmrexpM/4rrXiB/sGbkQ6itMrAIfn
 M7IbRuiSZS1unlySUVYu3SD6YBYnNi3G5EpbwfBNuT3H8//rVvtOFK4OD8cRYkxXRQmTvqa3
 3eDIHu/zr1HMKErm+2SD6PO9umRef8V82o2oaCLvf4WeIssFjwB0b6a12opuRP7yo3E3gTCS
 KmbUuLv1CtxKQF+fUV1cVaTPMyT25Od+RC1K+iOR0F54oUJvJeq7fUzbn/KdlhA8XPGzwGRy
 4zcsPWvwnXgfe5tk680fEKZVwOZKIEuJC3v+/yZpQzDvGYJvbyix0lHnrCzq43WefRHI5XTT
 QbM0WUIBIcGmq38+OgUsMYu4NzLu7uZFAcmp6h8g
Organization: Linaro
In-Reply-To: <20261202-ufs-watchdog-v1-1-05437511f23e@baylibre.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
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
Reply-To: Neil Armstrong <neil.armstrong@linaro.org>
X-Spam-Status: No, score=-22.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 00:55, David Lechner wrote:
> Call schedule() while polling for a transfer request to complete, so
> that the watchdog keeps being serviced during long reads and writes.
> 
> Nothing else on the path from the block layer to the UFS host calls it,
> so a write of a few hundred MiB, such as a disk image flashed by
> fastboot, runs into the watchdog timeout and resets the board.
> 
> Fixes: 7feafb0ae4f7 ("ufs: Add Initial Support for UFS subsystem")
> Signed-off-by: David Lechner <dlechner@baylibre.com>
> ---
>   drivers/ufs/ufs-uclass.c | 4 ++++
>   1 file changed, 4 insertions(+)
> 
> diff --git a/drivers/ufs/ufs-uclass.c b/drivers/ufs/ufs-uclass.c
> index 2ca4fb2a020..8c2555d9a20 100644
> --- a/drivers/ufs/ufs-uclass.c
> +++ b/drivers/ufs/ufs-uclass.c
> @@ -22,6 +22,7 @@
>   #include <phys2bus.h>
>   #include <scsi.h>
>   #include <ufs.h>
> +#include <u-boot/schedule.h>
>   #include <asm/io.h>
>   #include <asm/dma-mapping.h>
>   #include <linux/bitops.h>
> @@ -922,6 +923,9 @@ static int ufshcd_send_command(struct ufs_hba *hba, unsigned int task_tag)
>   
>   	start = get_timer(0);
>   	do {
> +		/* Large reads and writes can outlast the watchdog timeout */
> +		schedule();
> +
>   		intr_status = ufshcd_readl(hba, REG_INTERRUPT_STATUS);
>   		enabled_intr_status = intr_status & hba->intr_mask;
>   		ufshcd_writel(hba, intr_status, REG_INTERRUPT_STATUS);
> 
> ---
> base-commit: b087acc3a35723739373fe074066cd17a95c123b
> base-tree: https://git.u-boot-project.org/u-boot/u-boot.git WIP/02Dec2026-next
> change-id: 20261202-ufs-watchdog-d4f422440027
> 
> Best regards,
> --
> David Lechner <dlechner@baylibre.com>

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
