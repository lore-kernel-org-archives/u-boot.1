Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CBC6606A31D
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 09:19:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Yf51SA7J;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=E97h9w3W
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5FBCB60860;
	Wed,  9 Dec 2026 09:19:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OJnmyBc3iweA; Wed,  9 Dec 2026 09:19:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 836EF60883
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796807984;
	b=rTYsY55RPO/QukhlZmYv/FG5ts75vvtNjVnWHlzGOswSc4QEZYfet/dtu9H31jt/Gg8K
	 EZiilrFypvZZed0dINNGoHpX2NSJLc/lAq5vHAy0kTwxnpj+KiMMdalM4ocWg2AWLWvkM
	 OAoLgSrL9gWVIiF0T+vYUw9J67Em5bhIKDiJDhXbH4f6amc90CYBJLqRgrQfh0AYeE6CD
	 VAIs+Z+xPGOZYNPh4gownaOGpPZgFZ/BmW9kWuu+3clR6oWUXDLlEWOOOiu5gPjNYhpH+
	 HfchmpT6IDSRL/MKH/4DL5/w7sp37GT+t/PJ6lQoRNge8Il77cM+nxnQXzK9Eby+gMg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796807984;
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
	bh=EPG/WjPFclirMA815g44vrqncbKWwQd+bgEEsysm1VQ=;
	b=jjCshAk7CaEdDDLrmNgBLuYkPvjXVLEUdl/aKqr7ZAkvisfZGz3cUtkIWHwZQZ+rzXno
	 gnLFDqo/0+tXSDhLhlH1HWJbd+n2J9Q80qnADccu2TvsdszNAPAUnTnfbOsnKXKoPGd7Z
	 js9vfPmRxmX1qJ9q6qTmIsxGeGWwF8wo1AsHFIhY5hzgSL5Mee4KKi977Bk1YdhPLALxK
	 6o53gtu3mTLtDEtnQ3171SRMzsDQSSFmOKdlFNB27/2oYOZ8/v9JcXGHmPr9GnA1utf+a
	 0VYU1RfJmmg2eMoo1YTniX1YPzfg1fjSqDCTRAYiVX9xTo9n/w/5TobZ7pWPi2qYEIA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796807984;
	bh=EPG/WjPFclirMA815g44vrqncbKWwQd+bgEEsysm1VQ=;
	h=Date:From:Subject:To:Cc:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=Yf51SA7JPKDxtnegtlVhuwFu2HLivW9W7Q8yqR2xjGzG1wllLs7n4Vlq+5wxQm+x6
	 NNCVuPVPQ2ayafTAVwhMRrCovOjk6YLkZvgU9ks2hAzh524FE953k89FyjBnIrYw4O
	 7b+kTUOLuEVXSmxtVcQ85auu6DNiXiPyWvt4KzKcYjs/vGvPWSAlh8zOLCGg2YodCG
	 lcpZtc5glr7D0H9GcP1mjNdSF9mo3PkdeLBIaCcrSjcnG9PmyxQOA6GorkuxO/LdgX
	 fneLINA4HuPgEQBb1L5WTeRLDqCgwEHGUcgiEqglcwWX/AzaMom1fc2ZXT37buWuVa
	 1vsVC5XygIu5w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 836EF60883;
	Wed,  9 Dec 2026 09:19:44 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 5BD8E325
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 09:19:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 4CD4140448
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 09:19:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Z_aWtubW7Ikw for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 09:19:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 312E94043C
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::332"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::332; helo=mail-wm1-x332.google.com;
 envelope-from=neil.armstrong@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=E97h9w3W
Received: from mail-wm1-x332.google.com (mail-wm1-x332.google.com
 [IPv6:2a00:1450:4864:20::332])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 312E94043C
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 09:19:41 +0000 (UTC)
Received: by mail-wm1-x332.google.com with SMTP id
 5b1f17b1804b1-4bb61185057so4062255e9.1
 for <u-boot@lists.u-boot-project.org>; Wed, 09 Dec 2026 01:19:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796807980; x=1797412780;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=EPG/WjPFclirMA815g44vrqncbKWwQd+bgEEsysm1VQ=;
 b=E97h9w3W7GxNzXswYRJpAJnpn5Nr5aUh16wV8/6N5ghTb6UpexfDEmh4ruYTdfm5gI
 /wP2OLU2lIqFCxxXi+rYzLEKmtIKW1QCnt8KdgdMoNikX2hLItBuNJtRqL/GVGRjcJ7x
 KY5R7sYYgFPJ4c9MPp6fVgnMi923jDTQD6K1E+uykz4Z66RRGUn0bvz4qwp8ynDHCP/I
 NgLbKR8HjhbSUnq5oN4mxCqybzg8RgfDtBKB+W9Kh8jbCJxZsfapYexJ19Wy5Na+wuS5
 iRioIYo9+oTeEgvi/tmHvVHto52DvdS3ZTxdT5tltcFpDk4kVhTuwvlPvl7yiUeN3kUZ
 8PcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796807980; x=1797412780;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=EPG/WjPFclirMA815g44vrqncbKWwQd+bgEEsysm1VQ=;
 b=XgNhxFVuAup9QFkDK4qjeTbH/csItuO2ia6Ajby+GTH1G3m11QJa+vyWx01iJWubM4
 Ydl4UQQcO1usMITdcimXatFyRThFe1Bcovtgs1SkwfKuybF+0lxsOGs+UihF/rS2ISl+
 JFb/DkmiXomxqwQtEWEkaUR8KubfMBBONbNdJKOoMhjxmR6K8Rc5UkFbx0X6/OpMPmxb
 QYJ38upREsypSRg+ZV8yk0hVciU4EMx0NskT5eF5MrsK5bkd9yokzyl3PbPK1p5/XQHV
 YMeF8+M+5vw+E2eoc0KzVIVvKJgVaPfa6c0OZProkXJjrKqd4CYOSLNF7DmlPkwmiPUa
 FKxw==
X-Forwarded-Encrypted: i=1;
 AL+hErGg8VLoioJvsrLrLNERz+Z4Br/0rD4Kqdo1Mzz8jbcDurcDCE3JkhxHl0G3w2VZL4O3WTziOM0=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z/nbEDEFDvWy85h04ADvSdh9Zd1nHkocjRRhHQeYzkYDeK43ICl
 fjwmIO8Pa7CIRDmcAPZWzTUpUGN7e43WcritxMGsImazqQJYZ3w1AGaDTvKI8aHlxhs=
X-Gm-Gg: AZFdTZeJhzXzs+wj0pIT4PpxnhptjJLFcF2jY+y/85zVrN67q7PaKP38y+JUxTGSxhA
 1fcNAXhECsAlGoO5ZQwcgBydkYm+35BVNNtsaWs4GDBxaGc8uJA/o5BTRvEpibqbvhtxw1nyJlR
 aoIU74+I+TcAd8JR73UX/8SZ844EpgK0FtTjNkv8FWfh4gnV/4GKV1mdu+oPA042D160/iqwB+F
 bZtaMT01+xcBBQ6VKypmQ0gS6cnPisBa3cUTXtaFUClvp5AGZMzL8bRHuxlMLsaT80blJpE3DWD
 PRPXf1gjFyPXbTJUhIdjC389aa7nLZgF8c9TJmxCdbxG7RbzfORYyiETQU6mDh6n+iBPmwRk06K
 xEAeRcrRDVotd6G3AtC4XZJI9D+4GI1OGB26ceXk4/v+ylojGIuaobfxy713P89Hz6ySPrJroJW
 Z7leMXC0KdpSLFRj3UmusA5hOPwvJ1+vIj5bprjDmezsvPZb6Zu8etqABt18emsT9Z7KX4i0lwY
 1wbOIf6dXK+ItRplzbO+j96LrxuFV0miqAqpsijI5nwUEHBdiPcXJmw9w2O5KRLtslX9g600vze
 zlMPYqUH39t2NQoOH4fo9kS1RjyJGH+pJaigB4VqTRWpMen3gtPQH9fNsOZKOcFRMDwDsxTtNQb
 PAuJNGgU=
X-Received: by 2002:a05:600c:c093:b0:4bb:a5e1:8288 with SMTP id
 5b1f17b1804b1-4bc0ed27e28mr32891805e9.6.1796807979591; 
 Wed, 09 Dec 2026 01:19:39 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:c0dc:3650:11eb:d2ab?
 ([2a01:e0a:106d:1080:c0dc:3650:11eb:d2ab])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc11cda245sm30348665e9.4.2026.12.09.01.19.38
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 09 Dec 2026 01:19:39 -0800 (PST)
Message-ID: <c83a1dea-f629-4b20-a3cc-1800d456c632@linaro.org>
Date: Wed, 9 Dec 2026 10:19:38 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v2 2/6] ufs: add a power mode change notify hook
To: Julien Stephan <jstephan@baylibre.com>, u-boot@lists.u-boot-project.org,
 Yao Zi <me@ziyao.cc>
Cc: Lukasz Majewski <lukma@nabladev.com>, Yixun Lan <dlan@kernel.org>,
 Tom Rini <trini@konsulko.com>, E Shattow <e@freeshell.de>,
 Bhupesh Sharma <bhupesh.linux@gmail.com>,
 Neha Malcom Francis <n-francis@ti.com>,
 Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>,
 Quentin Schulz <quentin.schulz@cherry.de>, Marek Vasut <marex@nabladev.com>,
 Michal Simek <michal.simek@amd.com>, Johan Jonker <jbx6244@gmail.com>,
 Tim Ouyang <tim609@andestech.com>, Leo Liang <leo.liang@sifive.com>,
 Guillaume La Roque <glaroque@baylibre.com>,
 Trevor Gamblin <tgamblin@baylibre.com>
References: <20261209-k3-pico-itx-add-ufs-support-v2-0-e56f07aec547@baylibre.com>
 <20261209-k3-pico-itx-add-ufs-support-v2-2-e56f07aec547@baylibre.com>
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
In-Reply-To: <20261209-k3-pico-itx-add-ufs-support-v2-2-e56f07aec547@baylibre.com>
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/9/26 10:03, Julien Stephan wrote:
> Some host controllers need vendor specific configuration around the
> power mode change, e.g. to tune the PHY before switching to HS mode
> and to wait for its PLL to relock afterwards.
> 
> Add a pwr_change_notify() op, called with PRE_CHANGE before the PA
> attributes are programmed and with POST_CHANGE once the UIC power mode
> change succeeded. This mirrors the pwr_change_notify() variant op of
> the Linux UFS core, introduced in commit 7eb584db73be ("ufs: refactor
> configuring power mode").
> 
> Unlike Linux, which ignores the POST_CHANGE return value, an error
> from either call fails the power mode change. Linux keeps the link
> under runtime error handling and can recover later, while U-Boot
> configures the power mode once at probe: if the host could not
> complete its post change sequence (e.g. the PHY PLL did not relock),
> the link is unusable and it is better to fail the probe right away
> than on the first transfer.
> 
> Reviewed-by: Guillaume La Roque <glaroque@baylibre.com>
> Tested-by: Guillaume La Roque <glaroque@baylibre.com>
> Tested-by: Trevor Gamblin <tgamblin@baylibre.com>
> Signed-off-by: Julien Stephan <jstephan@baylibre.com>
> ---
>   drivers/ufs/ufs-uclass.c | 14 ++++++++++++++
>   drivers/ufs/ufs.h        | 13 +++++++++++++
>   2 files changed, 27 insertions(+)
> 
> diff --git a/drivers/ufs/ufs-uclass.c b/drivers/ufs/ufs-uclass.c
> index 2ca4fb2a020..c2306075d7b 100644
> --- a/drivers/ufs/ufs-uclass.c
> +++ b/drivers/ufs/ufs-uclass.c
> @@ -2031,6 +2031,13 @@ static int ufshcd_change_power_mode(struct ufs_hba *hba,
>   		return 0;
>   	}
>   
> +	ret = ufshcd_ops_pwr_change_notify(hba, PRE_CHANGE, pwr_mode);
> +	if (ret) {
> +		dev_err(hba->dev, "%s: pre power mode change notify failed %d\n",
> +			__func__, ret);
> +		return ret;
> +	}
> +
>   	/*
>   	 * Configure attributes for power mode change with below.
>   	 * - PA_RXGEAR, PA_ACTIVERXDATALANES, PA_RXTERMINATION,
> @@ -2070,6 +2077,13 @@ static int ufshcd_change_power_mode(struct ufs_hba *hba,
>   		return ret;
>   	}
>   
> +	ret = ufshcd_ops_pwr_change_notify(hba, POST_CHANGE, pwr_mode);
> +	if (ret) {
> +		dev_err(hba->dev, "%s: post power mode change notify failed %d\n",
> +			__func__, ret);
> +		return ret;
> +	}
> +
>   	/* Copy new Power Mode to power info */
>   	memcpy(&hba->pwr_info, pwr_mode, sizeof(struct ufs_pa_layer_attr));
>   
> diff --git a/drivers/ufs/ufs.h b/drivers/ufs/ufs.h
> index 9f55735602b..e303eef5237 100644
> --- a/drivers/ufs/ufs.h
> +++ b/drivers/ufs/ufs.h
> @@ -529,6 +529,9 @@ struct ufs_hba_ops {
>   				 enum ufs_notify_change_status);
>   	int (*link_startup_notify)(struct ufs_hba *hba,
>   				   enum ufs_notify_change_status);
> +	int (*pwr_change_notify)(struct ufs_hba *hba,
> +				 enum ufs_notify_change_status status,
> +				 struct ufs_pa_layer_attr *pwr_mode);
>   	int (*phy_initialization)(struct ufs_hba *hba);
>   	int (*device_reset)(struct ufs_hba *hba);
>   };
> @@ -759,6 +762,16 @@ static inline int ufshcd_ops_link_startup_notify(struct ufs_hba *hba,
>   	return 0;
>   }
>   
> +static inline int ufshcd_ops_pwr_change_notify(struct ufs_hba *hba,
> +					       enum ufs_notify_change_status status,
> +					       struct ufs_pa_layer_attr *pwr_mode)
> +{
> +	if (hba->ops && hba->ops->pwr_change_notify)
> +		return hba->ops->pwr_change_notify(hba, status, pwr_mode);
> +
> +	return 0;
> +}
> +
>   static inline int ufshcd_ops_phy_initialization(struct ufs_hba *hba)
>   {
>   	if (hba->ops && hba->ops->phy_initialization)
> 

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
