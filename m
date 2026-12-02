Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF1CB606A31A
	for <u-boot@archiver.kernel.org>; Wed,  2 Dec 2026 08:00:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=RNZOB3IL;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=q+pdI3nI
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 360B260791;
	Wed,  2 Dec 2026 08:00:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UDds8_RX1BGX; Wed,  2 Dec 2026 08:00:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7621C606F0
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796198450;
	b=p3B4BGE7akg66btJWotNZmSsKPpsRr2sZQyFk+yyTvx9LpBxND16o7cW3k2IbjEPSAzY
	 TH8wQ9KS34iJCJ56TllVDeuq0rF9+E1reCBtSeYSX9wUiAar19v0x6hh/f8QM0Uz2QhlU
	 yzlLGEsqPEZyfkusZHVE4dQPerEk/uVX2nV3FehmFty3DhCkYWJx0L9PqE3uyeO0k4KLf
	 84Xm9tXKyPw0ZNdsvh7cvT87L0HHVZ2bj6nKpnetr3/srzX+Hz/kuHFODYHvUMmBbUMCS
	 uip+qJcIAx+y0OXyKIurTwNKLzKvhPa5hIxmqqMq7b0GQpT0j32TmK+wEH4g644UdwQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796198450;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:Autocrypt:Organization:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Reply-To:Errors-To;
	bh=GRc6LhZKG0QCY/5GRkRg1JjqtAQk0rbPWRuPyK0Z9lA=;
	b=qVVyWhsu72/IkjVBUodrclgP6BaUl2XiLHy0PE/DDh1tU9joqVOXIQoiY1ucBIqFg03W
	 4gJkRbV+YYrAktsomaKnSKTUqP2H9ZU82ddU9kJU2XMUHLxtBZt5y0mrEUjcrS9st/MmY
	 To198EEYgoJkF8mkFkGTPcLLZBZHO0108ToniYyc01OTYR1xVft7YcbqFwlr67rq3uVxM
	 IB41evpnvL250ltAstWYQoOen+Q8QTxzP3Ff2KK17Wgm3nEVpRM6G0r+cNs/U2zLcUioF
	 J2yjR+kk5IdpQ62FgUF17+XBeibGRR6UtirYyy8ui3qA1KzHfhprZQbN4hPPYYoJQEg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796198450;
	bh=GRc6LhZKG0QCY/5GRkRg1JjqtAQk0rbPWRuPyK0Z9lA=;
	h=Date:From:Subject:To:Cc:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=RNZOB3ILsn4fAGhUFduCANseOBMsgFWBoozUoL3Y8lZzo4IC+KZmKVzE0no/jopcU
	 1hVCcoTMD+3xOOoR4Z5b4Ob5wiI3WUB5bn0WkQ/vBDOO7dUdafIhnuiaBDLjSWPLy2
	 M+vQuOavPax8HQELW0iH2Tgxj5lvzoRDb6V0XjFj8Lzy1CJ178uT885p2I+jaxHn6f
	 UPW0RjdaxScsgZ3erQRkH2UQ94DvbqyRNzbzSjEdt3j4ofqQpa9GGolPdXHugC60rc
	 1QEx7pyKw2dKFiEfuRg1qStoomankxaX0tjpqNJJTsPHeRuEnK7d/HUSHMr+xApegP
	 VbBQo4/4eocnw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7621C606F0;
	Wed,  2 Dec 2026 08:00:50 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 4D8CE2BD
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 08:00:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 3C69B80E73
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 08:00:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nSijAnNog3eq for <u-boot@lists.u-boot-project.org>;
 Wed,  2 Dec 2026 08:00:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 48EB080D2D
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::329"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::329; helo=mail-wm1-x329.google.com;
 envelope-from=neil.armstrong@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=q+pdI3nI
Received: from mail-wm1-x329.google.com (mail-wm1-x329.google.com
 [IPv6:2a00:1450:4864:20::329])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 48EB080D2D
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 08:00:43 +0000 (UTC)
Received: by mail-wm1-x329.google.com with SMTP id
 5b1f17b1804b1-4b79502c27aso128221135e9.1
 for <u-boot@lists.u-boot-project.org>; Wed, 02 Dec 2026 00:00:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796198442; x=1796803242;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=GRc6LhZKG0QCY/5GRkRg1JjqtAQk0rbPWRuPyK0Z9lA=;
 b=q+pdI3nI3yEruGG9F7LFy+CmeDJiu3PrJRs83wtK3VTpaZF+wBLZ5JEZ5W+exAgW8y
 BFUWTpYPoyXk4wHswek4UzUIjzFdYcGzLXHlFj5ojXFmPU6uBKpgtsS2Mup2WIZ5Ctvz
 rUlEDH8ZagUUU9Zrq8G2iuuE7fslAK4gxyPvJ07LHMMl7LC624SrUyh5SAWJJfJ0OGf4
 AreDOuyt75Oo6aXJqJ+W56iS4j/b1Q9trkX42Q+QVufY0ghvkMZO7gzV4MktSkFG6z9q
 lV0+UJNsJz41jylO5viyoiFLzx61KqtIQ2oIxu/gaugnWAQZygQWXK9SM6SXO+7pbMDw
 tj+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796198442; x=1796803242;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=GRc6LhZKG0QCY/5GRkRg1JjqtAQk0rbPWRuPyK0Z9lA=;
 b=lWZcuSm4VTPrdTs0lu5ELbF8CFPL5fk4w2XEf/pfHREc7HYfY8i6HovusG4hSehNyU
 fGE/prnjLl5mdmaNSprfU2+MCwVWdS1roIjBb3zcoxg49k2mWE6q38rS6uWqRT2MjZT4
 QS2HePWnFaxvwn6TAMdTGSYG8zRLmqEby1PDerI/J6H0r49DBzSCh8Qy1WCWrAIZhRfv
 OuuwBzw5r2E+EOQ7NW8Qf1DKta+0BitUbCWD+/f4htV/FGag9kTS0X7p8nilbLTBv4jo
 SjZdUzcQAstLRUfAd3ee6/kgS2qr+s+6fo+bSWppSFjGvQyGHaoJp52Woupi2gDzZmqu
 pK2g==
X-Forwarded-Encrypted: i=1;
 AL+hErEOXI5+ftVdrIrxuP2aSYv6P2qOvcmfBPpv5hFxYCn1iWS79Uu8Q5ozOMqxhvaa0UlUXGw8y8M=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z/+AE5nZ5/z+sEuNm9nMhnnZRitb6sixLOpBhf/KVOM4nMGT07S
 Aj2cgccQBTyaCUYbOBbOvei8W4VaRhkS728yEBsat8KPOYHx+W7RF4Sbj2Fm/oUHdXU=
X-Gm-Gg: AZFdTZeBT8zR1U3SHMQGL/5XBYjCGhxUD4gLglGLApKcTVdD2uI1M2sc83yDAVQNawz
 bQm0kKLA/WSEjmP2uyQrPic5S+XClrf40lVN/8V8zS5nS5QJqz+95JqgX1jnHoaQmMIdu1zIde5
 sZ5glHRuCKrYveVdfx6s96SmWfzfs1lc4vDTQe2EOCzteKhOLewOdCoMw78F63Vv8CHh5CitYaX
 N4ODKP3J9PnkS/bJwmODKOoUs8eDuTtUZsXLYvOyTcTNPtJRQ4pxfvOEkWu54/zOE8swk/J9QeS
 GthylNk2Pi5v+2GK1r8cNR/EH8/5xFWB3pPi7Qh0KlEgErES4dMgXglshrV89W3JKsxEvn1DzUY
 ta8YcLDYbglnyN5WhWQD0Ys3efZOrFutd1eGes75+7g4Pgrn0hVcFWpdwZKfYDRA8162j8GkM4+
 ufHkxDqZc20WociVIurskKBXwuJRx22lyhePm3ljsMPyYV/wgZDQr9wgQ8eiTR4316Lrkeiyq/D
 d6drq02kpujwwnxnmi69ehymSz07t3O3K0fW3ADWz+HAgWaYJiBXEsuiT1SN/vZId3l4ifdSYyz
 guPR8m6MmgLayj9tFpHMJphMoF7w1j1921ysdmLk+Dj6f8OIiWbST/oAVEf3hny5ORSP/OacHvM
 K+qKPXRU=
X-Received: by 2002:a05:600c:848d:b0:4ac:86c9:b09c with SMTP id
 5b1f17b1804b1-4bb88811da9mr807613015e9.13.1796198441475; 
 Wed, 02 Dec 2026 00:00:41 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:70ee:b799:4e14:5156?
 ([2a01:e0a:106d:1080:70ee:b799:4e14:5156])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6b110c50sm74216128f8f.37.2026.12.02.00.00.40
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 00:00:41 -0800 (PST)
Message-ID: <a445cb3e-a1d1-4244-a878-8ff670c3056f@linaro.org>
Date: Wed, 2 Dec 2026 09:00:40 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v2 1/5] ufs: check ufshcd_send_command() result in
 ufs_scsi_exec()
To: Bhaskar Valaboju <bhaskar.valaboju@oss.qualcomm.com>,
 u-boot@lists.u-boot-project.org, Sumit Garg <sumit.garg@kernel.org>,
 u-boot-qcom@groups.io
Cc: Bhupesh Sharma <bhupesh.linux@gmail.com>,
 Neha Malcom Francis <n-francis@ti.com>, Tom Rini <trini@konsulko.com>,
 Julien Stephan <jstephan@baylibre.com>,
 Macpaul Lin <macpaul.lin@mediatek.com>, =?UTF-8?Q?=C5=81ukasz_Majewski?=
 <lukma@nabladev.com>, Marek Vasut <marek.vasut+renesas@mailbox.org>,
 Padmarao Begari <padmarao.begari@amd.com>,
 Casey Connolly <casey.connolly@linaro.org>,
 Gopinath Sekar <gopinath.sekar@oss.qualcomm.com>,
 Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>,
 Federico Amedeo Izzo <federico@izzo.pro>
References: <20261202-ufs-mcq-v2-0-f46da4733bcb@oss.qualcomm.com>
 <20261202-ufs-mcq-v2-1-f46da4733bcb@oss.qualcomm.com>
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
In-Reply-To: <20261202-ufs-mcq-v2-1-f46da4733bcb@oss.qualcomm.com>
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/26 06:30, Bhaskar Valaboju wrote:
> ufs_scsi_exec() ignores the return value of ufshcd_send_command() and
> goes on to decode the OCS and response UPIU of a command that may
> have timed out or hit a controller error. The failure then only
> surfaces indirectly, as "Unexpected request response code" or as an
> OCS error, and the real cause (-ETIMEDOUT or a fatal error status) is
> lost.
> 
> Return the error from ufshcd_send_command() directly, as
> ufshcd_exec_dev_cmd() already does.
> 
> Signed-off-by: Bhaskar Valaboju <bhaskar.valaboju@oss.qualcomm.com>
> ---
>   drivers/ufs/ufs-uclass.c | 5 ++++-
>   1 file changed, 4 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/ufs/ufs-uclass.c b/drivers/ufs/ufs-uclass.c
> index 2ca4fb2a020..1fb1b4bfae2 100644
> --- a/drivers/ufs/ufs-uclass.c
> +++ b/drivers/ufs/ufs-uclass.c
> @@ -1679,6 +1679,7 @@ static int ufs_scsi_exec(struct udevice *scsi_dev, struct scsi_cmd *pccb)
>   	u32 upiu_flags;
>   	int ocs, result = 0;
>   	u8 scsi_status;
> +	int err;
>   
>   	pccb->status = 0;
>   	pccb->sensedatalen = 0;
> @@ -1689,7 +1690,9 @@ static int ufs_scsi_exec(struct udevice *scsi_dev, struct scsi_cmd *pccb)
>   
>   	ufshcd_cache_flush(pccb->pdata, pccb->datalen);
>   
> -	ufshcd_send_command(hba, TASK_TAG);
> +	err = ufshcd_send_command(hba, TASK_TAG);
> +	if (err)
> +		return err;
>   
>   	ufshcd_cache_invalidate(pccb->pdata, pccb->datalen);
>   
> 

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
